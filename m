From: "Paul Hendry" <paul@pshendry.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] syncthing: 0.12.25 -> 0.13.4
Date: Wed, 20 Jul 2016 18:54:14 +0000
Message-ID: <17128.patch.9cd515c68541@nixpkgs.nixlore.dev>
In-Reply-To: <17128@nixpkgs.nixlore.dev>
References: <17128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17128/commits/9cd515c68541469d403e35f86109a7eaa338dabe
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Rename v0.12.25 package from 'syncthing' to 'syncthing012'
* Remove syncthing011
---
 pkgs/applications/networking/syncthing/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index 9c99b08dc6f4..3de4133e7945 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -22,12 +22,12 @@ stdenv.mkDerivation rec {
     # Syncthing's build.go script expects this working directory
     cd src/github.com/syncthing/syncthing
 
-    go run build.go -no-upgrade install
+    go run build.go -no-upgrade -version v${version} install all
   '';
 
   installPhase = ''
     mkdir -p $out/bin
-    cp bin/syncthing $out/bin
+    cp bin/* $out/bin
   '';
 
   meta = {
