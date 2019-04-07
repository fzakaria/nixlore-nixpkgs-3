From: "David Meister" <thedavidmeister@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] use pname in installPhase for patchwork
Date: Sun, 07 Apr 2019 12:23:51 +0000
Message-ID: <59111.patch.fda89b28b528@nixpkgs.nixlore.dev>
In-Reply-To: <59111@nixpkgs.nixlore.dev>
References: <59111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59111/commits/fda89b28b5282d972cc0f1a05a0dab7c3d27caaf
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/ssb/patchwork/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/ssb/patchwork/default.nix b/pkgs/applications/networking/ssb/patchwork/default.nix
index f19bed3948b1..c8b8b5ef333c 100644
--- a/pkgs/applications/networking/ssb/patchwork/default.nix
+++ b/pkgs/applications/networking/ssb/patchwork/default.nix
@@ -27,10 +27,10 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir -p $out/{bin,share}
-    cp $src $out/share/patchwork.AppImage
-    echo "#!${runtimeShell}" > $out/bin/patchwork
-    echo "${appimage-run}/bin/appimage-run $out/share/patchwork.AppImage" >> $out/bin/patchwork
-    chmod +x $out/bin/patchwork $out/share/patchwork.AppImage
+    cp $src $out/share/${pname}
+    echo "#!${runtimeShell}" > $out/bin/${pname}
+    echo "${appimage-run}/bin/appimage-run $out/share/${pname}" >> $out/bin/${pname}
+    chmod +x $out/bin/${pname} $out/share/${pname}
   '';
 
   meta = with stdenv.lib; {
