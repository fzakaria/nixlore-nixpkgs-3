From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/29] goPackages.gx: init at 0.7.0
Date: Thu, 02 Jun 2016 00:12:13 +0000
Message-ID: <15914.patch.baaf801fb833@nixpkgs.nixlore.dev>
In-Reply-To: <15914@nixpkgs.nixlore.dev>
References: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914/commits/baaf801fb833e7e2c877abb9a132e2dc1fd5459d
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 1e2cfa423db9..ccf0a4dd7c98 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2445,6 +2445,23 @@ let
     ];
   };
 
+  gx = buildFromGitHub rec {
+    rev    = "v${version}";
+    version = "0.7.0";
+    owner  = "whyrusleeping";
+    repo   = "gx";
+    sha256 = "04skha3zdhyp5i5xg8ap0vnhxgzp32jf9iy9b3lfjpz6h8nbiby8";
+    prePatch = ''
+      substituteInPlace tests/lib/random-dep.go \
+        --replace "github.com/ipfs/go-ipfs/Godeps/_workspace/src/github.com/jbenet/go-random" \
+                  "github.com/jbenet/go-random"
+    '';
+    buildInputs = [
+      go-homedir semver cli-go go-git-ignore stump go-random
+      go-multiaddr go-multiaddr-net go-ipfs-api go-random-files
+    ];
+  };
+
   ipfs = buildFromGitHub{
     rev = "7070b4d878baad57dcc8da80080dd293aa46cabd";
     version = "2016-01-12";
