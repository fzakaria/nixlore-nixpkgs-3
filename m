From: "jD91mZM2" <me@krake.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feh: remove --theme=feh
Date: Wed, 09 May 2018 03:22:18 +0000
Message-ID: <40201.patch.424a3a754f2c@nixpkgs.nixlore.dev>
In-Reply-To: <40201@nixpkgs.nixlore.dev>
References: <40201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40201/commits/424a3a754f2ca0cc61cf5878cb5d5b12eaa25037
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whatever this is, it keeps adding --theme=feh to my ~/.fehbg every time I call it.
---
 pkgs/applications/graphics/feh/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/feh/default.nix b/pkgs/applications/graphics/feh/default.nix
index 475c8de97b91..0ca840159e15 100644
--- a/pkgs/applications/graphics/feh/default.nix
+++ b/pkgs/applications/graphics/feh/default.nix
@@ -31,8 +31,7 @@ stdenv.mkDerivation rec {
   '';
 
   postInstall = ''
-    wrapProgram "$out/bin/feh" --prefix PATH : "${libjpeg.bin}/bin" \
-                               --add-flags '--theme=feh'
+    wrapProgram "$out/bin/feh" --prefix PATH : "${libjpeg.bin}/bin"
     install -D -m 644 man/*.1 $out/share/man/man1
   '';
 
