From: "Christopher A. Williamson" <home@chrisaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rambox-pro: Switch to using correct electron path
Date: Sun, 05 May 2019 05:31:26 +0000
Message-ID: <60962.patch.886544102f78@nixpkgs.nixlore.dev>
In-Reply-To: <60962@nixpkgs.nixlore.dev>
References: <60962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60962/commits/886544102f78ad8a31566f953fc593f156d67bdc
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/instant-messengers/rambox/pro.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/rambox/pro.nix b/pkgs/applications/networking/instant-messengers/rambox/pro.nix
index 2054f4cea196..1106aa86a0a8 100644
--- a/pkgs/applications/networking/instant-messengers/rambox/pro.nix
+++ b/pkgs/applications/networking/instant-messengers/rambox/pro.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   '';
 
   postFixup = ''
-    makeWrapper ${electron}/lib/electron/.electron-wrapped $out/bin/ramboxpro \
+    makeWrapper ${electron}/bin/electron $out/bin/ramboxpro \
       --add-flags "$out/opt/RamboxPro/resources/app.asar.unpacked --without-update" \
       --prefix PATH : ${xdg_utils}/bin
   '';
