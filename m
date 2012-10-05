From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] - Make rili work with new autoconf versions
Date: Fri, 05 Oct 2012 06:42:27 +0000
Message-ID: <136.patch.91d58edafc01@nixpkgs.nixlore.dev>
In-Reply-To: <136@nixpkgs.nixlore.dev>
References: <136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136/commits/91d58edafc012223bcd86c4fa45231f7f3291a8a
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/rili/default.nix | 31 +------------------------------
 1 file changed, 1 insertion(+), 30 deletions(-)

diff --git a/pkgs/games/rili/default.nix b/pkgs/games/rili/default.nix
index 84bcf5efa7c2..9d5764a6307f 100644
--- a/pkgs/games/rili/default.nix
+++ b/pkgs/games/rili/default.nix
@@ -1,30 +1 @@
-{stdenv, fetchurl, SDL_mixer, SDL, autoconf, automake}:
-
-stdenv.mkDerivation {
-  name = "ri_li-2.0.1"; 
-  
-  src = fetchurl {
-    url = mirror://sourceforge/ri-li/Ri-li-2.0.1.tar.bz2;
-    sha256 = "f71ccc20c37c601358d963e087ac0d524de8c68e96df09c3aac1ae65edd38dbd";
-  };
-
-  patches = [ ./moderinze_cpp.patch ];
-
-  preConfigure = ''
-    export CPPFLAGS="-I${SDL}/include -I${SDL}/include/SDL -I${SDL_mixer}/include"
-  '';
-  
-  buildInputs = [SDL SDL_mixer autoconf automake];
-  
-  meta = {
-    homepage = http://ri-li.sourceforge.net;
-    license = "GPL2+";
-    description = "A children's train game";
-    longDescription = ''
-     Ri-li is an arcade game licensed under the GPL (General Public License).
-You drive a toy wood engine in many levels and you must collect all the coaches
-to win.
-    '';
-    maintainers = with stdenv.lib.maintainers; [ jcumming ];
-  };
-}
+import ./pkgs/top-level/all-packages.nix
