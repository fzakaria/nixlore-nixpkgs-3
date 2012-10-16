From: "Eduard Carreras" <ecarreras@gisce.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Changing copy files to symbolic links to them
Date: Tue, 16 Oct 2012 17:38:11 +0000
Message-ID: <157.patch.febe086bba7f@nixpkgs.nixlore.dev>
In-Reply-To: <157@nixpkgs.nixlore.dev>
References: <157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157/commits/febe086bba7f7f1ad718b57adc3c966eb2567935
X-GitHub-Login: ecarreras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/virtualbox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 1c5063fc034b..ba01d8c4d41e 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -114,7 +114,7 @@ in stdenv.mkDerivation {
     mkdir -p $out/share/icons/hicolor
     for size in `ls -1 $libexec/icons`; do
       mkdir -p $out/share/icons/hicolor/$size/apps
-      cp $libexec/icons/$size/*.png $out/share/icons/hicolor/$size/apps
+      ln -s $libexec/icons/$size/*.png $out/share/icons/hicolor/$size/apps
     done
   '';
 
