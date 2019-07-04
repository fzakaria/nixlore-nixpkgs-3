From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/24] Bring include path autodetect logic over from Cling
Date: Thu, 04 Jul 2019 22:53:45 +0000
Message-ID: <64319.patch.6db2953cf720@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319/commits/6db2953cf720f63cb3131960d88758601142b7f5
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/cling/default.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
index 4a1f996e6331..b4882ec2e0a2 100644
--- a/pkgs/development/interpreters/cling/default.nix
+++ b/pkgs/development/interpreters/cling/default.nix
@@ -72,14 +72,22 @@ let
   flags = [
     "-nostdinc"
     "-nostdinc++"
-    "-I" "${stdenv.cc.cc}/include/c++/${stdenv.cc.cc.version}"
+    "-isystem" "${glibc.dev}/include"
     "-I" "${unwrapped}/include"
-    "-I" "${glibc.dev}/include"
-    "-I" "${stdenv.cc.cc}/include/c++/${stdenv.cc.cc.version}/$(${stdenv.cc}/bin/gcc -dumpmachine)"
-    "-I" "${stdenv.cc.cc}/include/c++/${stdenv.cc.cc.version}/backward"
     "-I" "${unwrapped}/lib/clang/5.0.2/include"
   ];
 
+  # Autodetect the include paths for the compiler used to build Cling, in the same way Cling does at
+  # https://github.com/root-project/cling/blob/master/lib/Interpreter/CIFactory.cpp#L108:L112
+  # Note: it would be nice to put the compiler in Cling's PATH and let it do this by itself, but
+  # unfortunately passing -nostdinc/-nostdinc++ disables Cling's autodetection logic.
+  compilerIncludeFlags = runCommand "compiler-include-flags.txt" {} ''
+    export LC_ALL=C
+    ${stdenv.cc}/bin/c++ -xc++ -E -v /dev/null 2>&1 | sed -n -e '/^.include/,''${' -e '/^ \/.*++/p' -e '}' > tmp
+    sed -e 's/^/-isystem /' -i tmp
+    tr '\n' ' ' < tmp > $out
+  '';
+
 in
 
 runCommand "cling-${unwrapped.version}" {
@@ -88,5 +96,6 @@ runCommand "cling-${unwrapped.version}" {
   inherit (unwrapped) meta;
 } ''
   makeWrapper $unwrapped/bin/cling $out/bin/cling \
+    --add-flags "$(cat ${compilerIncludeFlags})" \
     --add-flags "$flags"
 ''
