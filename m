From: "Chris Martin" <ch.martin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unetbootin: set QT_X11_NO_MITSHM=1
Date: Sat, 20 May 2017 18:46:16 +0000
Message-ID: <25945.patch.726b9028f55e@nixpkgs.nixlore.dev>
In-Reply-To: <25945@nixpkgs.nixlore.dev>
References: <25945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25945/commits/726b9028f55e5ec8f83186aa047d1ada9b1c579c
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/cd-dvd/unetbootin/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/cd-dvd/unetbootin/default.nix b/pkgs/tools/cd-dvd/unetbootin/default.nix
index 7d4a341f555e..14076a757f49 100644
--- a/pkgs/tools/cd-dvd/unetbootin/default.nix
+++ b/pkgs/tools/cd-dvd/unetbootin/default.nix
@@ -46,7 +46,8 @@ stdenv.mkDerivation rec {
     cp unetbootin.desktop $out/share/applications
 
     wrapProgram $out/bin/unetbootin \
-      --prefix PATH : ${stdenv.lib.makeBinPath [ which p7zip mtools ]}
+      --prefix PATH : ${stdenv.lib.makeBinPath [ which p7zip mtools ]} \
+      --set QT_X11_NO_MITSHM 1
   '';
 
   meta = with stdenv.lib; {
