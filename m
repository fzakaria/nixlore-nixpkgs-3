From: "Andrew Okin" <forkk@forkk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg_utils: fix replacement of which with type -P
Date: Wed, 13 Apr 2016 23:37:02 +0000
Message-ID: <14674.patch.09d659aaf5b5@nixpkgs.nixlore.dev>
In-Reply-To: <14674@nixpkgs.nixlore.dev>
References: <14674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14674/commits/09d659aaf5b530e3bc6f47cdb2846dd405f83dbd
X-GitHub-Login: Forkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xdg-utils/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
index e7233d0f7145..e3e7bf09de02 100644
--- a/pkgs/tools/X11/xdg-utils/default.nix
+++ b/pkgs/tools/X11/xdg-utils/default.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     substituteInPlace $out/bin/xdg-mime \
       --replace "/usr/bin/file" "${file}/bin/file"
 
-    sed 's# which # type -P #g' -i "$out"/bin/*
+    sed 's#which # type -P #g' -i "$out"/bin/*
   '';
 
   meta = with stdenv.lib; {
