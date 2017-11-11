From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] steam-chrootenv: add missing libbz2 link
Date: Sat, 11 Nov 2017 03:14:06 +0000
Message-ID: <31512.patch.d7d89467a487@nixpkgs.nixlore.dev>
In-Reply-To: <31512@nixpkgs.nixlore.dev>
References: <31512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31512/commits/d7d89467a4871d7e083480873ded7cea65c0a441
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/chrootenv.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index 856e4f6c6c15..1cfbdefb0d9e 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -69,6 +69,8 @@ in buildFHSUserEnv rec {
 
   extraBuildCommands = ''
     mkdir -p steamrt
+    ln -s libbz2.so.1.0.6 $out/lib/libbz2.so.1.0
+    ln -s libbz2.so.1.0.6 $out/lib32/libbz2.so.1.0
     ln -s ../lib/steam-runtime steamrt/${steam-runtime-wrapped.arch}
     ${lib.optionalString (steam-runtime-wrapped-i686 != null) ''
       ln -s ../lib32/steam-runtime steamrt/${steam-runtime-wrapped-i686.arch}
