From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/29] goPackages.go-multiaddr-net: init at d4cfd691db9f50e430528f682ca603237b0eaae0
Date: Thu, 02 Jun 2016 00:12:07 +0000
Message-ID: <15914.patch.556e859ab927@nixpkgs.nixlore.dev>
In-Reply-To: <15914@nixpkgs.nixlore.dev>
References: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914/commits/556e859ab9272dfdc60019dd6fca443277c95942
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 33273b73910e..47c183237ca5 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2391,6 +2391,14 @@ let
     propagatedBuildInputs = [ go-multihash ];
   };
 
+  go-multiaddr-net = buildFromGitHub rec {
+    rev    = "d4cfd691db9f50e430528f682ca603237b0eaae0";
+    owner  = "jbenet";
+    repo   = "go-multiaddr-net";
+    sha256 = "031xb8j5nysw052cm36rjn19c5wkjf8dh8x21vrbyb7220h5zp90";
+    propagatedBuildInputs = [ go-multiaddr utp ];
+  };
+
   tar-utils = buildFromGitHub rec {
     rev    = "beab27159606f5a7c978268dd1c3b12a0f1de8a7";
     owner  = "whyrusleeping";
