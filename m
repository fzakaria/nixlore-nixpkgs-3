From: "Albin Stjerna" <albin.stjerna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update syncthing to 0.10.12.
Date: Mon, 15 Dec 2014 16:08:08 +0000
Message-ID: <5345.patch.bba5dd15318b@nixpkgs.nixlore.dev>
In-Reply-To: <5345@nixpkgs.nixlore.dev>
References: <5345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5345/commits/bba5dd15318b467f39ca4cba98118efd34732d71
X-GitHub-Login: amandasystems
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/syncthing/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index d062ced97582..bc7f65e7b348 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   name = "syncthing-${version}";
-  version = "0.10.11";
+  version = "0.10.12";
 
   src = fetchgit {
     url = "git://github.com/syncthing/syncthing.git";
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
     export GOPATH="`pwd`/Godeps/_workspace:`pwd`/dependencies"
 
-    #go test -cpu=1,2,4 ./...
+    go test -cpu=1,2,4 ./...
 
     mkdir ./bin
 
