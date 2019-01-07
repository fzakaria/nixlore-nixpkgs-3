From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_05/10]_iv:_don=E2=80=99t_patch_elf_on_darwin?=
Date: Mon, 07 Jan 2019 04:25:17 +0000
Message-ID: <53540.patch.1570f451e3a3@nixpkgs.nixlore.dev>
In-Reply-To: <53540@nixpkgs.nixlore.dev>
References: <53540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53540/commits/1570f451e3a3c9e29a76ade546d66904cf918b40
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/iv/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/iv/default.nix b/pkgs/applications/science/biology/iv/default.nix
index f204d9bbca96..010bbf727acc 100644
--- a/pkgs/applications/science/biology/iv/default.nix
+++ b/pkgs/applications/science/biology/iv/default.nix
@@ -15,11 +15,12 @@ stdenv.mkDerivation rec
     postInstall = ''
       for dir in $out/*; do # */
         if [ -d $dir/lib ]; then
-	  mv $dir/* $out # */
+          mv $dir/* $out # */
           rmdir $dir
           break
         fi
       done
+    '' + stdenv.lib.optionalString (!stdenv.isDarwin) ''
       patchelf --add-needed ${libX11}/lib/libX11.so $out/lib/libIVhines.so
     '';
     meta = with stdenv.lib;
