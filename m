From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages: vendor deleted patches in /7
Date: Mon, 14 Dec 2026 03:20:19 +0000
Message-ID: <602167.patch.68262423ee67@nixpkgs.nixlore.dev>
In-Reply-To: <602167@nixpkgs.nixlore.dev>
References: <602167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602167/commits/68262423ee67864d97e3c1d9357316512bf5d2db
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notes:
- removed in /10 rather than copied along

Closes: https://github.com/NixOS/nixpkgs/issues/602137
---
 .../rocm-modules/10/rocm-comgr/default.nix    |  9 +-
 ...294b0d1d25f277f9d1cbb2c9e09c7600e210.patch | 73 ++++++++++++++
 .../rocm-modules/7/llvm/default.nix           |  9 +-
 ...44fc3eacadcafdd4ada3e3184a092b6f26c5.patch | 97 +++++++++++++++++++
 ...dc04863d38c57cfd2e6fc60a1cf5a613fd8e.patch | 68 +++++++++++++
 .../rocm-modules/7/rocm-comgr/default.nix     | 14 +--
 6 files changed, 248 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/development/rocm-modules/7/llvm/c7de294b0d1d25f277f9d1cbb2c9e09c7600e210.patch
 create mode 100644 pkgs/development/rocm-modules/7/rocm-comgr/2c1e44fc3eacadcafdd4ada3e3184a092b6f26c5.patch
 create mode 100644 pkgs/development/rocm-modules/7/rocm-comgr/7002dc04863d38c57cfd2e6fc60a1cf5a613fd8e.patch

diff --git a/pkgs/development/rocm-modules/10/rocm-comgr/default.nix b/pkgs/development/rocm-modules/10/rocm-comgr/default.nix
index 5b8e5b8155a3..05b66b9e7658 100644
--- a/pkgs/development/rocm-modules/10/rocm-comgr/default.nix
+++ b/pkgs/development/rocm-modules/10/rocm-comgr/default.nix
@@ -28,12 +28,9 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   patches = [
-    # [Comgr] Extend ISA compatibility
-    (fetchpatch {
-      hash = "sha256-X2VPGigK582J+a/u2Kg74w25/+CTpVWU9D3Eqgnb2PU=";
-      url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/7002dc04863d38c57cfd2e6fc60a1cf5a613fd8e.patch";
-      relative = "amd/comgr";
-    })
+    # Fix: CCOB compat patch used coerced (featureless) name for output filename,
+    # causing CLR's code_obj_map key to miss when looking up device ISA with features
+    ./fix-ccob-compat-output-filename.patch
   ];
 
   postPatch =
diff --git a/pkgs/development/rocm-modules/7/llvm/c7de294b0d1d25f277f9d1cbb2c9e09c7600e210.patch b/pkgs/development/rocm-modules/7/llvm/c7de294b0d1d25f277f9d1cbb2c9e09c7600e210.patch
new file mode 100644
index 000000000000..7ac150f140f0
--- /dev/null
+++ b/pkgs/development/rocm-modules/7/llvm/c7de294b0d1d25f277f9d1cbb2c9e09c7600e210.patch
@@ -0,0 +1,73 @@
+--- a/include/clang/Driver/OffloadBundler.h
++++ b/include/clang/Driver/OffloadBundler.h
+@@ -23,6 +23,7 @@
+ #include <llvm/Support/MemoryBuffer.h>
+ #include <string>
+ #include <vector>
++#include <set>
+ 
+ namespace clang {
+ 
+@@ -65,6 +66,13 @@
+   ListBundleIDsInFile(llvm::StringRef InputFileName,
+                       const OffloadBundlerConfig &BundlerConfig);
+ 
++  // Collect available bundle IDs into a std::set. Return true if an error was
++  // found.
++  static llvm::Error
++  GetBundleIDsInFile(llvm::StringRef InputFileName,
++                     const OffloadBundlerConfig &BundlerConfig,
++                     std::set<std::string> &BundleIds);
++
+   llvm::Error BundleFiles();
+   llvm::Error UnbundleFiles();
+   llvm::Error UnbundleArchive();
+--- a/lib/Driver/OffloadBundler.cpp
++++ b/lib/Driver/OffloadBundler.cpp
+@@ -1359,6 +1359,46 @@
+   return FH->listBundleIDs(DecompressedInput);
+ }
+ 
++// List bundle IDs. Return true if an error was found.
++Error OffloadBundler::GetBundleIDsInFile(StringRef InputFileName,
++                                         const OffloadBundlerConfig &BundlerConfig,
++                                         std::set<std::string> &BundleIDs) {
++  // Open Input file.
++  ErrorOr<std::unique_ptr<MemoryBuffer>> CodeOrErr =
++      MemoryBuffer::getFileOrSTDIN(InputFileName);
++  if (std::error_code EC = CodeOrErr.getError())
++    return createFileError(InputFileName, EC);
++
++  // Decompress the input if necessary.
++  Expected<std::unique_ptr<MemoryBuffer>> DecompressedBufferOrErr =
++      CompressedOffloadBundle::decompress(**CodeOrErr, BundlerConfig.Verbose);
++  if (!DecompressedBufferOrErr)
++    return createStringError(
++        inconvertibleErrorCode(),
++        "Failed to decompress input: " +
++            llvm::toString(DecompressedBufferOrErr.takeError()));
++
++  MemoryBuffer &DecompressedInput = **DecompressedBufferOrErr;
++
++  // Select the right files handler.
++  Expected<std::unique_ptr<FileHandler>> FileHandlerOrErr =
++      CreateFileHandler(DecompressedInput, BundlerConfig);
++  if (!FileHandlerOrErr)
++    return FileHandlerOrErr.takeError();
++
++  std::unique_ptr<FileHandler> &FH = *FileHandlerOrErr;
++  assert(FH);
++
++  std::set<StringRef> BundleIDsRefs;
++  if (auto Error = FH->getBundleIDs(DecompressedInput, BundleIDsRefs))
++      return Error;
++
++  for (auto bundle_id : BundleIDsRefs)
++      BundleIDs.insert(bundle_id.str());
++  
++  return Error::success();
++}
++
+ /// @brief Checks if a code object \p CodeObjectInfo is compatible with a given
+ /// target \p TargetInfo.
+ /// @link https://clang.llvm.org/docs/ClangOffloadBundler.html#bundle-entry-id
diff --git a/pkgs/development/rocm-modules/7/llvm/default.nix b/pkgs/development/rocm-modules/7/llvm/default.nix
index 4fbb9fb0d1c9..751f85af8d1e 100644
--- a/pkgs/development/rocm-modules/7/llvm/default.nix
+++ b/pkgs/development/rocm-modules/7/llvm/default.nix
@@ -467,12 +467,9 @@ overrideLlvmPackagesRocm (s: {
           ./clang-log-jobs.diff
           ./opt-offload-compress-on-by-default.patch
           ./perf-shorten-gcclib-include-paths.patch
-          (fetchpatch {
-            # [ClangOffloadBundler]: Add GetBundleIDsInFile to OffloadBundler
-            hash = "sha256-OsarDZXuJ5vAXTP4i0NBUeK/r6tQPumaqmMWkf29UtM=";
-            url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/c7de294b0d1d25f277f9d1cbb2c9e09c7600e210.patch";
-            relative = "clang";
-          })
+          # [ClangOffloadBundler]: Add GetBundleIDsInFile to OffloadBundler
+          # Used to exist here: "https://github.com/GZGavinZhao/rocm-llvm-project/commit/c7de294b0d1d25f277f9d1cbb2c9e09c7600e210.patch";
+          ./c7de294b0d1d25f277f9d1cbb2c9e09c7600e210.patch
         ];
         # ROCm 7.2 commits 4dda51261a6 "Replace hostexec with upstream rpc"
         # and 2ca1509d6d2 "Put the RTL, Back!", added CGEmitEmissaryExec.cpp which
diff --git a/pkgs/development/rocm-modules/7/rocm-comgr/2c1e44fc3eacadcafdd4ada3e3184a092b6f26c5.patch b/pkgs/development/rocm-modules/7/rocm-comgr/2c1e44fc3eacadcafdd4ada3e3184a092b6f26c5.patch
new file mode 100644
index 000000000000..f15ea9f770ed
--- /dev/null
+++ b/pkgs/development/rocm-modules/7/rocm-comgr/2c1e44fc3eacadcafdd4ada3e3184a092b6f26c5.patch
@@ -0,0 +1,97 @@
+--- a/src/comgr-compiler.cpp
++++ b/src/comgr-compiler.cpp
+@@ -20,6 +20,7 @@
+ #include "comgr-env.h"
+ #include "comgr-spirv-command.h"
+ #include "comgr-unbundle-command.h"
++#include "comgr-metadata.h"
+ #include "lld/Common/CommonLinkerContext.h"
+ #include "lld/Common/Driver.h"
+ #include "clang/CodeGen/CodeGenAction.h"
+@@ -1378,17 +1379,72 @@
+            << "   Unbundled Files Extension: ." << FileExtension << "\n";
+     }
+ 
++    std::set<std::string> CoEntryIds;
++    if (auto Error = OffloadBundler::GetBundleIDsInFile(InputFilePath, BundlerConfig, CoEntryIds)) {
++      if (env::shouldEmitVerboseLogs()) {
++        LogS << "Failed to get bundle IDs in "
++             << InputFilePath
++             << ", not trying to coerce compatible archs\n";
++        LogS.flush();
++      }
++    }
++    std::set<std::pair<std::string, std::string>> entry_ids_with_idents;
++    for (const auto& CoEntryId : CoEntryIds) {
++      std::string TargetIdent;
++      size_t Pos = std::string::npos;
++      for (const auto& Prefix : {"hipv4-", "hip-"}) {
++        if ((Pos = CoEntryId.find(Prefix)) == 0) {
++          TargetIdent = CoEntryId.substr(std::char_traits<char>::length(Prefix));
++          break;
++        }
++      }
++
++      if (TargetIdent.empty()) {
++        continue;
++      }
++
++      entry_ids_with_idents.emplace(CoEntryId, TargetIdent);
++    }
++
++    // Bundler target and output names
+     for (StringRef Entry : ActionInfo->BundleEntryIDs) {
++      std::string CompatEntry = Entry.str();
++
++      std::string EntryIdent;
++      size_t Pos = std::string::npos;
++      for (const auto& Prefix : {"hipv4-", "hip-"}) {
++        if ((Pos = Entry.find(Prefix)) == 0) {
++          EntryIdent = Entry.substr(std::char_traits<char>::length(Prefix));
++          break;
++        }
++      }
++
++      if (!EntryIdent.empty()) {
++        std::string BestEntry;
++        for (const auto& [CoEntry, CoIdent] : entry_ids_with_idents) {
++          if (EntryIdent == CoIdent) {
++            BestEntry = CoEntry;
++            break;
++          } else if (metadata::isCompatibleIsaName(EntryIdent, CoIdent)) {
++            BestEntry = CoEntry;
++          }
++        }
++
++        if (!BestEntry.empty()) {
++          CompatEntry = BestEntry;
++        }
++      }
++
+       // Add an output file for each target
+       SmallString<128> OutputFilePath = OutputDir;
+       sys::path::append(OutputFilePath,
+-                        OutputPrefix + "-" + Entry + "." + FileExtension);
++                        OutputPrefix + "-" + CompatEntry + "." + FileExtension);
+ 
+-      BundlerConfig.TargetNames.emplace_back(Entry);
++      BundlerConfig.TargetNames.emplace_back(CompatEntry);
+       BundlerConfig.OutputFileNames.emplace_back(OutputFilePath);
+ 
+       if (env::shouldEmitVerboseLogs()) {
+-        LogS << "\tBundle Entry ID: " << Entry << "\n"
++        LogS << "\tBundle (Compat)Entry ID: " << CompatEntry << "\n"
+              << "\tOutput Filename: " << OutputFilePath << "\n";
+         LogS.flush();
+       }
+--- a/src/comgr-metadata.h
++++ b/src/comgr-metadata.h
+@@ -28,6 +28,8 @@
+ 
+ bool isValidIsaName(llvm::StringRef IsaName);
+ 
++bool isCompatibleIsaName(llvm::StringRef IsaName, llvm::StringRef CodeObjectIsaName);
++
+ amd_comgr_status_t getElfIsaName(DataObject *DataP, std::string &IsaName);
+ 
+ amd_comgr_status_t lookUpCodeObject(DataObject *DataP,
diff --git a/pkgs/development/rocm-modules/7/rocm-comgr/7002dc04863d38c57cfd2e6fc60a1cf5a613fd8e.patch b/pkgs/development/rocm-modules/7/rocm-comgr/7002dc04863d38c57cfd2e6fc60a1cf5a613fd8e.patch
new file mode 100644
index 000000000000..ebf873405c0b
--- /dev/null
+++ b/pkgs/development/rocm-modules/7/rocm-comgr/7002dc04863d38c57cfd2e6fc60a1cf5a613fd8e.patch
@@ -0,0 +1,68 @@
+--- a/src/comgr-metadata.cpp
++++ b/src/comgr-metadata.cpp
+@@ -547,6 +547,55 @@
+     strLiteralLength(ClangOffloadBundlerMagic);
+ } // namespace
+ 
++struct GfxPattern {
++  StringRef root;
++  StringRef suffixes;
++};
++
++static bool matches(const GfxPattern& p, const StringRef s) {
++  if (p.root.size() + 1 != s.size()) {
++    return false;
++  }
++  if (0 != std::memcmp(p.root.data(), s.data(), p.root.size())) {
++    return false;
++  }
++  return p.suffixes.find(s[p.root.size()]) != std::string::npos;
++}
++
++static bool isGfx900EquivalentProcessor(const StringRef processor) {
++  return matches(GfxPattern{"gfx90", "029c"}, processor);
++}
++
++static bool isGfx900SupersetProcessor(const StringRef processor) {
++  return matches(GfxPattern{"gfx90", "0269c"}, processor);
++}
++
++static bool isGfx1030EquivalentProcessor(const StringRef processor) {
++  return matches(GfxPattern{"gfx103", "0123456"}, processor);
++}
++
++static bool isGfx1010EquivalentProcessor(const StringRef processor) {
++  return matches(GfxPattern{"gfx101", "0"}, processor);
++}
++
++static bool isGfx1010SupersetProcessor(const StringRef processor) {
++  return matches(GfxPattern{"gfx101", "0123"}, processor);
++}
++
++static bool isIsaCompatible(const StringRef isaIdent, const StringRef codeObjectIdent) {
++  if (isaIdent == codeObjectIdent) {
++    return true;
++  } else if (isGfx900SupersetProcessor(isaIdent) && isGfx900EquivalentProcessor(codeObjectIdent)) {
++    return true;
++  } else if (isGfx1010SupersetProcessor(isaIdent) && isGfx1010EquivalentProcessor(codeObjectIdent)) {
++    return true;
++  } else if (isGfx1030EquivalentProcessor(isaIdent) && isGfx1030EquivalentProcessor(codeObjectIdent)) {
++    return true;
++  } else {
++    return false;
++  }
++}
++
+ bool isCompatibleIsaName(StringRef IsaName, StringRef CodeObjectIsaName) {
+   if (IsaName == CodeObjectIsaName) {
+     return true;
+@@ -562,7 +611,8 @@
+     return false;
+   }
+ 
+-  if (CodeObjectIdent.Processor != IsaIdent.Processor) {
++  if (CodeObjectIdent.Processor != IsaIdent.Processor
++      && !isIsaCompatible(IsaIdent.Processor, CodeObjectIdent.Processor)) {
+     return false;
+   }
+ 
diff --git a/pkgs/development/rocm-modules/7/rocm-comgr/default.nix b/pkgs/development/rocm-modules/7/rocm-comgr/default.nix
index e7663a1f7130..ad026ac49393 100644
--- a/pkgs/development/rocm-modules/7/rocm-comgr/default.nix
+++ b/pkgs/development/rocm-modules/7/rocm-comgr/default.nix
@@ -29,17 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     # [Comgr] Extend ISA compatibility
-    (fetchpatch {
-      hash = "sha256-X2VPGigK582J+a/u2Kg74w25/+CTpVWU9D3Eqgnb2PU=";
-      url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/7002dc04863d38c57cfd2e6fc60a1cf5a613fd8e.patch";
-      relative = "amd/comgr";
-    })
+    # Used to exist here: "https://github.com/GZGavinZhao/rocm-llvm-project/commit/7002dc04863d38c57cfd2e6fc60a1cf5a613fd8e.patch";
+    ./7002dc04863d38c57cfd2e6fc60a1cf5a613fd8e.patch
     # [Comgr] Extend ISA compatibility for CCOB
-    (fetchpatch {
-      hash = "sha256-/50I+PqxL3oaQMqg5vR7+ibUcXO1SvfXBdw/sybRt1o=";
-      url = "https://github.com/GZGavinZhao/rocm-llvm-project/commit/2c1e44fc3eacadcafdd4ada3e3184a092b6f26c5.patch";
-      relative = "amd/comgr";
-    })
+    # Used to exist here: "https://github.com/GZGavinZhao/rocm-llvm-project/commit/2c1e44fc3eacadcafdd4ada3e3184a092b6f26c5.patch";
+    ./2c1e44fc3eacadcafdd4ada3e3184a092b6f26c5.patch
     # Fix: CCOB compat patch used coerced (featureless) name for output filename,
     # causing CLR's code_obj_map key to miss when looking up device ISA with features
     ./fix-ccob-compat-output-filename.patch
