From: "Reno Reckling" <e-github@wthack.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/window-managers/i3/lock-fancy.nix
Date: Sat, 21 Mar 2020 16:00:28 +0000
Message-ID: <83083.patch.accabd163ee8@nixpkgs.nixlore.dev>
In-Reply-To: <83083@nixpkgs.nixlore.dev>
References: <83083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83083/commits/accabd163ee823983b5501a606542eca8173a9e2
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Enteee <ducksource@duckpond.ch>
---
 pkgs/applications/window-managers/i3/lock-fancy.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/i3/lock-fancy.nix b/pkgs/applications/window-managers/i3/lock-fancy.nix
index 4017ed170368..b6b354021d96 100644
--- a/pkgs/applications/window-managers/i3/lock-fancy.nix
+++ b/pkgs/applications/window-managers/i3/lock-fancy.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
     sha256 = "00lqsvz1knb8iqy8lnkn3sf4c2c4nzb0smky63qf48m8za5aw9b1";
   };
   patchPhase = ''
-    sed -i -e "s|(mktemp|(${coreutils}/bin/mktemp|" i3lock-fancy
+    sed -i -e "s|mktemp|${coreutils}/bin/mktemp|" i3lock-fancy
     sed -i -e "s|'rm -f |'${coreutils}/bin/rm -f |" i3lock-fancy
     sed -i -e "s|scrot -z |${scrot}/bin/scrot -z |" i3lock-fancy
     sed -i -e "s|convert |${imagemagick.out}/bin/convert |" i3lock-fancy
