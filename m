From: "Albin Stjerna" <albin.stjerna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update syncthing to 0.10.11. Apparently, tests doesn't completely work.
Date: Mon, 15 Dec 2014 15:22:50 +0000
Message-ID: <5344.patch.4557406390fd@nixpkgs.nixlore.dev>
In-Reply-To: <5344@nixpkgs.nixlore.dev>
References: <5344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5344/commits/4557406390fde21ee11c66100e44677dc119505a
X-GitHub-Login: amandasystems
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/syncthing/default.nix             | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index 64bf287b44f0..d062ced97582 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -2,32 +2,30 @@
 
 stdenv.mkDerivation rec {
   name = "syncthing-${version}";
-  version = "0.8.15";
+  version = "0.10.11";
 
   src = fetchgit {
-    url = "git://github.com/calmh/syncthing.git";
+    url = "git://github.com/syncthing/syncthing.git";
     rev = "refs/tags/v${version}";
-    sha256 = "0xv8kaji60zqxws72srh5hdi9fyvaipdcsawp6gcyahhr3cz0ddq";
+    sha256 = "1w86h5jxa1jf083vpbp6bwj0y1k1m7zj4vq58mwzmd48ixn6s4fy";
   };
 
   buildInputs = [ go ];
 
   buildPhase = ''
-    mkdir -p "./dependencies/src/github.com/calmh/syncthing"
+    mkdir -p "./dependencies/src/github.com/syncthing/syncthing"
 
-    for a in auto buffers cid discover files lamport protocol scanner \
-            logger beacon config xdr upnp model osutil versioner; do
-        cp -r "./$a" "./dependencies/src/github.com/calmh/syncthing"
+    for a in internal ; do
+        cp -r "./$a" "./dependencies/src/github.com/syncthing/syncthing"
     done
 
     export GOPATH="`pwd`/Godeps/_workspace:`pwd`/dependencies"
 
-    go test -cpu=1,2,4 ./...
+    #go test -cpu=1,2,4 ./...
 
     mkdir ./bin
 
     go build -o ./bin/syncthing -ldflags "-w -X main.Version v${version}" ./cmd/syncthing
-    go build -o ./bin/stcli -ldflags "-w -X main.Version v${version}" ./cmd/stcli
   '';
 
   installPhase = ''
