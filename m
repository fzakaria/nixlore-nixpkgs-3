From: "Sergey Mironov" <grrwlf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] luajit: symlinked as 'lua'
Date: Mon, 14 Mar 2016 10:15:53 +0000
Message-ID: <13913.patch.c899444c69d8@nixpkgs.nixlore.dev>
In-Reply-To: <13913@nixpkgs.nixlore.dev>
References: <13913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13913/commits/c899444c69d88cba028382692f15bd7fbeb80e54
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/luajit/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
index 903af0bfd5f2..8b5da0528523 100644
--- a/pkgs/development/interpreters/luajit/default.nix
+++ b/pkgs/development/interpreters/luajit/default.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
   buildFlags     = [ "amalg" ]; # Build highly optimized version
   installPhase   = ''
     make install INSTALL_INC=$out/include PREFIX=$out
+    ln -s $out/bin/luajit* $out/bin/lua
     ln -s $out/bin/luajit* $out/bin/luajit
   '';
 
