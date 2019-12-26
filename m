From: "Hamish Mackenzie" <Hamish.Mackenzie@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darktable: fix missing lensfun files
Date: Thu, 26 Dec 2019 07:47:28 +0000
Message-ID: <76529.patch.c61ae45b08b1@nixpkgs.nixlore.dev>
In-Reply-To: <76529@nixpkgs.nixlore.dev>
References: <76529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76529/commits/c61ae45b08b1b21735daae2eb7b0bcb7e5f0a3da
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When darktable starts we get an error that looks like this:

[iop_lens]: could not load lensfun database in
`/nix/store/...-darktable-3.0.0/share/lensfun/version_2'!
---
 pkgs/applications/graphics/darktable/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/darktable/default.nix b/pkgs/applications/graphics/darktable/default.nix
index 1abde3ddafce..03eaf3935a3a 100644
--- a/pkgs/applications/graphics/darktable/default.nix
+++ b/pkgs/applications/graphics/darktable/default.nix
@@ -37,7 +37,9 @@ stdenv.mkDerivation rec {
   # darktable changed its rpath handling in commit
   # 83c70b876af6484506901e6b381304ae0d073d3c and as a result the
   # binaries can't find libdarktable.so, so change LD_LIBRARY_PATH in
-  # the wrappers:
+  # the wrappers.
+  # We also need to add a symlink to the shared dir containing the
+  # lensfun database:
   preFixup = let
     libPathEnvVar = if stdenv.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
     libPathPrefix = "$out/lib/darktable" + stdenv.lib.optionalString stdenv.isLinux ":${ocl-icd}/lib";
@@ -45,6 +47,7 @@ stdenv.mkDerivation rec {
     gappsWrapperArgs+=(
       --prefix ${libPathEnvVar} ":" "${libPathPrefix}"
     )
+    ln -s ${lensfun}/share/lensfun $out/share
   '';
 
   meta = with stdenv.lib; {
