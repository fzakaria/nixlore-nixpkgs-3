From: "Brendan Long" <self@brendanlong.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] syncthing: Update to 0.10.17
Date: Tue, 06 Jan 2015 08:28:56 +0000
Message-ID: <5599.patch.9d23d09bc902@nixpkgs.nixlore.dev>
In-Reply-To: <5599@nixpkgs.nixlore.dev>
References: <5599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5599/commits/9d23d09bc90222926364eecc4d5c5b02aa85ffc3
X-GitHub-Login: brendanlong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/syncthing/default.nix          | 26 ++++++++++---------
 .../syncthing/fix-go-1.4-range.patch          | 14 ++++++++++
 2 files changed, 28 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/applications/networking/syncthing/fix-go-1.4-range.patch

diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
index 64bf287b44f0..09facfab3d51 100644
--- a/pkgs/applications/networking/syncthing/default.nix
+++ b/pkgs/applications/networking/syncthing/default.nix
@@ -1,33 +1,35 @@
-{ stdenv, fetchurl, fetchgit, go }:
+{ stdenv, fetchgit, go }:
 
 stdenv.mkDerivation rec {
   name = "syncthing-${version}";
-  version = "0.8.15";
+  version = "0.10.17";
 
   src = fetchgit {
-    url = "git://github.com/calmh/syncthing.git";
+    url = "git://github.com/syncthing/syncthing.git";
     rev = "refs/tags/v${version}";
-    sha256 = "0xv8kaji60zqxws72srh5hdi9fyvaipdcsawp6gcyahhr3cz0ddq";
+    sha256 = "1hv0va7234rgyahn8xvpyj1bsbmn7ifsyqm7b3ghhybinclghp1w";
   };
 
   buildInputs = [ go ];
 
-  buildPhase = ''
-    mkdir -p "./dependencies/src/github.com/calmh/syncthing"
+  patches = [
+    # Remove when Go 1.4 is available in Nix, or when this pull request is released:
+    # https://github.com/syncthing/syncthing/pull/1183
+    ./fix-go-1.4-range.patch
+  ];
 
-    for a in auto buffers cid discover files lamport protocol scanner \
-            logger beacon config xdr upnp model osutil versioner; do
-        cp -r "./$a" "./dependencies/src/github.com/calmh/syncthing"
-    done
+  buildPhase = ''
+    mkdir -p "./dependencies/src/github.com/syncthing/syncthing"
+    cp -r internal "./dependencies/src/github.com/syncthing/syncthing"
 
     export GOPATH="`pwd`/Godeps/_workspace:`pwd`/dependencies"
 
-    go test -cpu=1,2,4 ./...
+    # Tests can't be run in parallel because TestPredictableRandom relies on global state
+    go run build.go test
 
     mkdir ./bin
 
     go build -o ./bin/syncthing -ldflags "-w -X main.Version v${version}" ./cmd/syncthing
-    go build -o ./bin/stcli -ldflags "-w -X main.Version v${version}" ./cmd/stcli
   '';
 
   installPhase = ''
diff --git a/pkgs/applications/networking/syncthing/fix-go-1.4-range.patch b/pkgs/applications/networking/syncthing/fix-go-1.4-range.patch
new file mode 100644
index 000000000000..8aacc68bd988
--- /dev/null
+++ b/pkgs/applications/networking/syncthing/fix-go-1.4-range.patch
@@ -0,0 +1,14 @@
+diff --git a/internal/model/queue_test.go b/internal/model/queue_test.go
+index 3745664..96aaf38 100644
+--- a/internal/model/queue_test.go
++++ b/internal/model/queue_test.go
+@@ -191,7 +191,7 @@ func BenchmarkJobQueuePushPopDone10k(b *testing.B) {
+ 		for _, f := range files {
+ 			q.Push(f.Name)
+ 		}
+-		for range files {
++		for _ = range files {
+ 			n, _ := q.Pop()
+ 			q.Done(n)
+ 		}
+--
