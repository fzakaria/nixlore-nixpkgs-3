From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] - Make rili work with new autoconf versions
Date: Fri, 05 Oct 2012 06:42:28 +0000
Message-ID: <136.patch.66e43a52972d@nixpkgs.nixlore.dev>
In-Reply-To: <136@nixpkgs.nixlore.dev>
References: <136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136/commits/66e43a52972dca165433860ba3734c6a2bfeb42b
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/rili/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/rili/default.nix b/pkgs/games/rili/default.nix
index 84bcf5efa7c2..934213279fad 100644
--- a/pkgs/games/rili/default.nix
+++ b/pkgs/games/rili/default.nix
@@ -12,6 +12,7 @@ stdenv.mkDerivation {
 
   preConfigure = ''
     export CPPFLAGS="-I${SDL}/include -I${SDL}/include/SDL -I${SDL_mixer}/include"
+    autoreconf -i
   '';
   
   buildInputs = [SDL SDL_mixer autoconf automake];
