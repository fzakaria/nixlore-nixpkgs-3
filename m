From: "Patrick Callahan" <pxcallahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] clean up tmux/default.nix comments
Date: Fri, 05 Feb 2016 21:00:36 +0000
Message-ID: <12838.patch.27e2dc39c083@nixpkgs.nixlore.dev>
In-Reply-To: <12838@nixpkgs.nixlore.dev>
References: <12838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12838/commits/27e2dc39c08394bf1e2b0b7464d94f8caae05df8
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/tmux/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/tools/misc/tmux/default.nix b/pkgs/tools/misc/tmux/default.nix
index e35a7d55af4a..7789e4e99a96 100644
--- a/pkgs/tools/misc/tmux/default.nix
+++ b/pkgs/tools/misc/tmux/default.nix
@@ -13,10 +13,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ncurses libevent ];
 
-#  prePatch = ''
-#    sed -e '/256colors.pl/d;d;d' -i 112.diff
-#  '';
-
   patches = copyPathToStore ./tmux-truecolor-gh112.patch;
 
   configureFlags = [
