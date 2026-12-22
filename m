From: "bodharma" <bohdan@lesiv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ipfs-cluster: fix Go 1.27 build and peer disconnect hang
Date: Tue, 22 Dec 2026 22:31:03 +0000
Message-ID: <606178.patch.3038fa1aa0e4@nixpkgs.nixlore.dev>
In-Reply-To: <606178@nixpkgs.nixlore.dev>
References: <606178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606178/commits/3038fa1aa0e44ee5c42ce592550e9ebbc62957d7
X-GitHub-Login: bodharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gorpc-finish-peer-stream.patch            | 13 +++++++
 pkgs/by-name/ip/ipfs-cluster/package.nix      | 22 ++++++++++++
 .../ipfs-cluster/test-header-byte-limit.patch | 34 +++++++++++++++++++
 3 files changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/ip/ipfs-cluster/gorpc-finish-peer-stream.patch
 create mode 100644 pkgs/by-name/ip/ipfs-cluster/test-header-byte-limit.patch

diff --git a/pkgs/by-name/ip/ipfs-cluster/gorpc-finish-peer-stream.patch b/pkgs/by-name/ip/ipfs-cluster/gorpc-finish-peer-stream.patch
new file mode 100644
index 000000000000..b04e7a2f1a68
--- /dev/null
+++ b/pkgs/by-name/ip/ipfs-cluster/gorpc-finish-peer-stream.patch
@@ -0,0 +1,13 @@
+diff --git a/client.go b/client.go
+index 20e9102..df2ae9b 100644
+--- a/client.go
++++ b/client.go
+@@ -375,6 +375,8 @@ func (c *Client) MultiStream(
+ 			if err != nil {
+ 				teeCancels[i]() // cancel context for this so that we close the send channel
+ 			}
++			// A send selected before this call finished must still be able to complete.
++			drainChannel(vArgsChannels.Index(i))
+ 		}(i)
+ 	}
+ 
diff --git a/pkgs/by-name/ip/ipfs-cluster/package.nix b/pkgs/by-name/ip/ipfs-cluster/package.nix
index 401e224b57a6..0423a37c540a 100644
--- a/pkgs/by-name/ip/ipfs-cluster/package.nix
+++ b/pkgs/by-name/ip/ipfs-cluster/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  fetchpatch,
 }:
 
 buildGoModule (finalAttrs: {
@@ -17,6 +18,27 @@ buildGoModule (finalAttrs: {
     hash = "sha256-d0lFvxYwJXV6RtI3mDjDwCrD5DUOYWq3aOZv7tNZnBE=";
   };
 
+  # Exercise the byte limit independently of Go 1.27's header value count limit.
+  patches = [ ./test-header-byte-limit.patch ];
+
+  postConfigure =
+    let
+      swissGo127 = fetchpatch {
+        url = "https://github.com/cockroachdb/swiss/commit/aa852fb3c14e2d34704a42ee989711108b6f4200.patch";
+        stripLen = 1;
+        includes = [ "runtime_go1.20.go" ];
+        hash = "sha256-tzCOFoHDnjMQ6Zk8687L5NCZFRHcksKhBg6m8SjDcmw=";
+      };
+    in
+    ''
+      swiss=vendor/github.com/cockroachdb/swiss
+      gorpc=vendor/github.com/libp2p/go-libp2p-gorpc
+      chmod u+w "$swiss" "$gorpc"
+      patch -d "$swiss" -p1 < ${swissGo127}
+      # Keep uploads to the remaining peers running after a peer disconnects.
+      patch -d "$gorpc" -p1 < ${./gorpc-finish-peer-stream.patch}
+    '';
+
   checkFlags =
     let
       skippedTests = [
diff --git a/pkgs/by-name/ip/ipfs-cluster/test-header-byte-limit.patch b/pkgs/by-name/ip/ipfs-cluster/test-header-byte-limit.patch
new file mode 100644
index 000000000000..0f7df3db84b0
--- /dev/null
+++ b/pkgs/by-name/ip/ipfs-cluster/test-header-byte-limit.patch
@@ -0,0 +1,34 @@
+--- a/api/common/api_test.go
++++ b/api/common/api_test.go
+@@ -9,6 +9,7 @@
+ 	"net/http/httputil"
+ 	"os"
+ 	"path/filepath"
++	"strings"
+ 	"testing"
+ 	"time"
+ 
+@@ -370,9 +371,7 @@
+ 
+ func makeLongHeaderShaper(size int) requestShaper {
+ 	return func(req *http.Request) error {
+-		for sz := size; sz > 0; sz -= 8 {
+-			req.Header.Add("Foo", "bar")
+-		}
++		req.Header.Set("Foo", strings.Repeat("x", size))
+ 		return nil
+ 	}
+ }
+--- a/api/ipfsproxy/ipfsproxy_test.go
++++ b/api/ipfsproxy/ipfsproxy_test.go
+@@ -1069,9 +1069,7 @@
+ 		t.Fatal(err)
+ 	}
+ 	for _, tc := range testcases {
+-		for size := 0; size < tc.headerSize; size += 8 {
+-			req.Header.Add("Foo", "bar")
+-		}
++		req.Header.Set("Foo", strings.Repeat("x", tc.headerSize))
+ 		res, err := http.DefaultClient.Do(req)
+ 		if err != nil {
+ 			t.Fatal("should forward requests to ipfs host: ", err)
