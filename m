From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xen: enable structuredAttrs
Date: Sat, 26 Dec 2026 22:49:40 +0000
Message-ID: <607807.patch.9d4cd2d22fef@nixpkgs.nixlore.dev>
In-Reply-To: <607807@nixpkgs.nixlore.dev>
References: <607807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607807/commits/9d4cd2d22fefb64b2d4c5850ed179673f567d3e6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xen/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index 4bdd3ad65da4..615fa11b2bf7 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -419,7 +419,7 @@ stdenv.mkDerivation (finalAttrs: {
     # We also need to wrap pygrub, which lies in $out/libexec/xen/bin.
     ''
       wrapPythonPrograms
-      wrapPythonProgramsIn "$out/libexec/xen/bin" "$out ''${pythonPath[*]}"
+      wrapPythonProgramsIn "$out/libexec/xen/bin" "$out" "''${pythonPath[@]}"
     '';
 
   postFixup = ''
@@ -450,6 +450,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     branch = majorMinor finalAttrs.version;
 
