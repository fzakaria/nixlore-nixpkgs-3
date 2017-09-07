From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cctools: Add patch for extra flag for sierra hack
Date: Thu, 07 Sep 2017 23:00:04 +0000
Message-ID: <29096.patch.2c6ab8aadbe6@nixpkgs.nixlore.dev>
In-Reply-To: <29096@nixpkgs.nixlore.dev>
References: <29096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29096/commits/2c6ab8aadbe6beaeb822cb38ddcf010d3576cf56
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch is drawn from [1], a back-port of [2].

Eventually, we might consider doing something for GNU binutils too, in
order that we switch (the normal) ld-wrapper to always use this to
leverage ld to resolve libraries, rather than faking it in bash.

[1]: https://github.com/obsidiansystems/cctools-port/tree/libs-normalize-17.03
[2]: https://github.com/tpoechtrager/cctools-port/pull/34
---
 .../cctools/ld-dump-normalized-args.patch     | 133 ++++++++++++++++++
 pkgs/os-specific/darwin/cctools/port.nix      |   3 +-
 pkgs/top-level/all-packages.nix               |   9 +-
 3 files changed, 142 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/os-specific/darwin/cctools/ld-dump-normalized-args.patch

diff --git a/pkgs/os-specific/darwin/cctools/ld-dump-normalized-args.patch b/pkgs/os-specific/darwin/cctools/ld-dump-normalized-args.patch
new file mode 100644
index 000000000000..a35cd7ab3cd5
--- /dev/null
+++ b/pkgs/os-specific/darwin/cctools/ld-dump-normalized-args.patch
@@ -0,0 +1,133 @@
+ cctools/ld64/src/ld/Options.cpp | 42 ++++++++++++++++++++++++++++++++++++++++-
+ cctools/ld64/src/ld/Options.h   |  6 ++++++
+ cctools/ld64/src/ld/ld.cpp      |  9 +++++++++
+ 3 files changed, 56 insertions(+), 1 deletion(-)
+
+diff --git a/cctools/ld64/src/ld/Options.cpp b/cctools/ld64/src/ld/Options.cpp
+index e7f2e32..154445a 100644
+--- a/cctools/ld64/src/ld/Options.cpp
++++ b/cctools/ld64/src/ld/Options.cpp
+@@ -133,6 +133,43 @@ bool Options::FileInfo::checkFileExists(const Options& options, const char *p)
+     return false;
+ }
+ 
++std::vector<std::string> Options::FileInfo::lib_cli_argument() const
++{
++	// fIndirectDylib unused
++	bool special = options.fReExport || options.fLazyLoad || options.fUpward;
++
++	if (options.fBundleLoader) {
++		if (special) throw "internal error; bundle loader cannot have these extra attributes";
++		return {"-bundle-loader", path};
++	} else {
++		std::vector<std::string> args = {};
++		if (options.fReExport) {
++			args.push_back("-reexport_library");
++			args.push_back(path);
++		}
++		else if (options.fLazyLoad) {
++			args.push_back("-lazy_library");
++			args.push_back(path);
++		}
++		else if (options.fUpward) {
++			args.push_back("-upward_library");
++			args.push_back(path);
++		}
++		else {
++			// bare path
++			args.push_back(path);
++		}
++
++		// This one alone can be combined with the others
++		if (options.fWeakImport) {
++			args.push_back("-weak_library");
++			args.push_back(path);
++		}
++
++		return args;
++	}
++}
++
+ 
+ Options::Options(int argc, const char* argv[])
+ 	: fOutputFile("a.out"), fArchitecture(0), fSubArchitecture(0), fArchitectureName("unknown"), fOutputKind(kDynamicExecutable), 
+@@ -199,7 +236,7 @@ Options::Options(int argc, const char* argv[])
+ 	  fMacVersionMin(ld::macVersionUnset), fIOSVersionMin(ld::iOSVersionUnset), fWatchOSVersionMin(ld::wOSVersionUnset), // ld64-port: added fWatchOSVersionMin(ld::wOSVersionUnset) - https://gist.github.com/tpoechtrager/6537a058dfb4d587fff4
+ 	  fSaveTempFiles(false), fSnapshotRequested(false), fPipelineFifo(NULL),
+ 	  fDependencyInfoPath(NULL), fDependencyFileDescriptor(-1), fMaxDefaultCommonAlign(0), fFilePreference(kModTime),
+-	  fForceTextBasedStub(false)
++	  fForceTextBasedStub(false), fDumpNormalizedLibArgs(false)
+ {
+ 	this->checkForClassic(argc, argv);
+ 	this->parsePreCommandLineEnvironmentSettings();
+@@ -2305,6 +2342,9 @@ void Options::parse(int argc, const char* argv[])
+ 				fprintf (stdout, "ld64: For information on command line options please use 'man ld'.\n");
+ 				exit (0);
+ 			}
++			else if ( strcmp(arg, "--dump-normalized-lib-args") == 0 ) {
++				fDumpNormalizedLibArgs = true;
++			}
+ 			else if ( strcmp(arg, "-arch") == 0 ) {
+ 				parseArch(argv[++i]);
+ 			}
+diff --git a/cctools/ld64/src/ld/Options.h b/cctools/ld64/src/ld/Options.h
+index 8801873..bcb4b4f 100644
+--- a/cctools/ld64/src/ld/Options.h
++++ b/cctools/ld64/src/ld/Options.h
+@@ -176,6 +176,10 @@ public:
+         // Returns true if a previous call to checkFileExists() succeeded.
+         // Returns false if the file does not exist of checkFileExists() has never been called.
+         bool missing() const { return modTime==0; }
++
++        // Serialize the file info as a command line argument that would be parsed as the same file
++        // info. Best effort if some attributes cannot be preserved through the round trip.
++        std::vector<std::string> lib_cli_argument() const;
+ 	};
+ 
+ 	struct ExtraSection {
+@@ -475,6 +479,7 @@ public:
+ 	std::string					getSDKVersionStr() const;
+ 	std::string					getPlatformStr() const;
+ 	uint8_t						maxDefaultCommonAlign() const { return fMaxDefaultCommonAlign; }
++	bool						dumpNormalizedLibArgs() const { return fDumpNormalizedLibArgs; }
+ 
+ 	static uint32_t				parseVersionNumber32(const char*);
+ 
+@@ -784,6 +789,7 @@ private:
+ 	uint8_t								fMaxDefaultCommonAlign;
+ 	FilePreference						fFilePreference;
+ 	bool								fForceTextBasedStub;
++	bool								fDumpNormalizedLibArgs;
+ };
+ 
+ 
+diff --git a/cctools/ld64/src/ld/ld.cpp b/cctools/ld64/src/ld/ld.cpp
+index f4c48d8..ec3a38e 100644
+--- a/cctools/ld64/src/ld/ld.cpp
++++ b/cctools/ld64/src/ld/ld.cpp
+@@ -49,6 +49,7 @@
+ #include <dlfcn.h>
+ #include <AvailabilityMacros.h>
+ 
++#include <iostream>
+ #include <string>
+ #include <map>
+ #include <set>
+@@ -1187,6 +1188,14 @@ int main(int argc, const char* argv[])
+ 		
+ 		// create object to track command line arguments
+ 		Options options(argc, argv);
++		if (options.dumpNormalizedLibArgs()) {
++			for (auto info : options.getInputFiles()) {
++				for (auto arg : info.lib_cli_argument()) {
++					std::cout << arg << '\0';
++				}
++			}
++			exit(0);
++		}
+ 		InternalState state(options);
+ 		
+ 		// allow libLTO to be overridden by command line -lto_library
+-- 
+2.10.1 (Apple Git-78)
+
diff --git a/pkgs/os-specific/darwin/cctools/port.nix b/pkgs/os-specific/darwin/cctools/port.nix
index 202426e78726..930a10efab24 100644
--- a/pkgs/os-specific/darwin/cctools/port.nix
+++ b/pkgs/os-specific/darwin/cctools/port.nix
@@ -1,6 +1,7 @@
 { stdenv, fetchFromGitHub, autoconf, automake, libtool_2
 , llvm, libcxx, libcxxabi, clang, libuuid
 , libobjc ? null
+, enableDumpNormalizedLibArgs ? false
 }:
 
 let
@@ -26,7 +27,7 @@ let
       # See https://github.com/tpoechtrager/cctools-port/issues/24. Remove when that's fixed.
       ./undo-unknown-triple.patch
       ./ld-tbd-v2.patch
-    ];
+    ] ++ stdenv.lib.optional enableDumpNormalizedLibArgs ./ld-dump-normalized-args.patch;
 
     enableParallelBuilding = true;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cfa69c8ad706..55ec02c726b4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4786,6 +4786,11 @@ with pkgs;
   clang-sierraHack = clang.override {
     name = "clang-wrapper-with-reexport-hack";
     useMacosReexportHack = true;
+    binutils = binutils.override {
+      cctools = darwin.cctools.override {
+        enableDumpNormalizedLibArgs = true;
+      };
+    };
   };
 
   clang_4  = llvmPackages_4.clang;
@@ -11095,13 +11100,13 @@ with pkgs;
     cmdline = callPackage ../os-specific/darwin/command-line-tools {};
     apple-source-releases = callPackage ../os-specific/darwin/apple-source-releases { };
   in apple-source-releases // rec {
-    cctools_cross = callPackage (forcedNativePackages.callPackage ../os-specific/darwin/cctools/port.nix {}).cross {
+    cctools_cross = callPackage (forcedNativePackages.callPackages ../os-specific/darwin/cctools/port.nix {}).cross {
       cross = assert targetPlatform != buildPlatform; targetPlatform;
       inherit maloader;
       xctoolchain = xcode.toolchain;
     };
 
-    cctools = (callPackage ../os-specific/darwin/cctools/port.nix {
+    cctools = (callPackages ../os-specific/darwin/cctools/port.nix {
       inherit libobjc;
       stdenv = if stdenv.isDarwin then stdenv else libcxxStdenv;
     }).native;
