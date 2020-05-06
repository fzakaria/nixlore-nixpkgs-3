From: "Michael Lingelbach" <m.j.lbach@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Alacritty: change icon to compat svg
Date: Wed, 06 May 2020 19:41:48 +0000
Message-ID: <87132.patch.a8b040329dd0@nixpkgs.nixlore.dev>
In-Reply-To: <87132@nixpkgs.nixlore.dev>
References: <87132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87132/commits/a8b040329dd0c06e3019a33408f18b2985ee7098
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/alacritty/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/alacritty/default.nix b/pkgs/applications/misc/alacritty/default.nix
index 3135c1f88312..518ec310ffbe 100644
--- a/pkgs/applications/misc/alacritty/default.nix
+++ b/pkgs/applications/misc/alacritty/default.nix
@@ -103,7 +103,7 @@ rustPlatform.buildRustPackage rec {
       cp -r $releaseDir/osx/Alacritty.app $out/Applications/Alacritty.app
     '' else ''
       install -D extra/linux/Alacritty.desktop -t $out/share/applications/
-      install -D extra/logo/alacritty-term.svg $out/share/icons/hicolor/scalable/apps/Alacritty.svg
+      install -D extra/logo/compat/alacritty-term.svg $out/share/icons/hicolor/scalable/apps/Alacritty.svg
 
       # patchelf generates an ELF that binutils' "strip" doesn't like:
       #    strip: not enough room for program headers, try linking with -N
