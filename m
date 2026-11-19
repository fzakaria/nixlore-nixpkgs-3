From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: use unwrapped Clang for eBPF
Date: Thu, 19 Nov 2026 21:09:00 +0000
Message-ID: <590602.patch.ab628c6b673f@nixpkgs.nixlore.dev>
In-Reply-To: <590602@nixpkgs.nixlore.dev>
References: <590602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590602/commits/ab628c6b673fcec9b37c852aa38819431fefb572
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/os-specific/linux/systemd/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 9a3f01572e32..ad8bac1a06e4 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -222,6 +222,7 @@ assert withVarlinkMonitord -> withLibBPF;
 
 let
   wantCurl = withRemote || withImportd || withImds;
+  bpfClang = lib.getExe' buildPackages.llvmPackages.clang-unwrapped "clang";
 
   # Use the command below to update `releaseTimestamp` on every (major) version
   # change. More details in the commentary at mesonFlags.
@@ -271,7 +272,9 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch =
     lib.optionalString withLibBPF ''
       substituteInPlace src/bpf/meson.build \
-        --replace-fail "find_program('clang'" "find_program('${stdenv.cc.targetPrefix}clang'"
+        --replace-fail "find_program('clang'" "find_program('${bpfClang}'" \
+        --replace-fail 'clang = cc.cmd_array()' "clang = '${bpfClang}'" \
+        --replace-fail 'bpf_clang_flags = [' "bpf_clang_flags = ['-isystem', '${lib.getDev stdenv.cc.libc}/include',"
     ''
     + lib.optionalString withUkify ''
       substituteInPlace src/ukify/ukify.py \
@@ -340,7 +343,6 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withLibBPF [
     bpftools
-    buildPackages.llvmPackages.clang
     buildPackages.llvmPackages.libllvm
   ]
   ++ lib.optionals withRust [
