From: "Thomas Pham" <thomas.pham@ithings.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Follow common nixpkgs pattern for the version number
Date: Sat, 25 Nov 2017 12:04:58 +0000
Message-ID: <32026.patch.f607cc966957@nixpkgs.nixlore.dev>
In-Reply-To: <32026@nixpkgs.nixlore.dev>
References: <32026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32026/commits/f607cc966957ba3ff9ebb7cae2bf6bdf0c89a848
X-GitHub-Login: thpham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kompose/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kompose/default.nix b/pkgs/applications/networking/cluster/kompose/default.nix
index 284bbca0dcd9..b2c97d1ea396 100644
--- a/pkgs/applications/networking/cluster/kompose/default.nix
+++ b/pkgs/applications/networking/cluster/kompose/default.nix
@@ -2,12 +2,12 @@
 
 buildGoPackage rec {
   name = "kompose-${version}";
-  version = "v1.5.0";
+  version = "1.5.0";
 
   goPackagePath = "github.com/kubernetes/kompose";
 
   src = fetchFromGitHub {
-    rev = version;
+    rev = "v${version}";
     owner = "kubernetes";
     repo = "kompose";
     sha256 = "1r5f8jbr2c1xxb5fpfgy23w4m30zahhmrw23jlk1hpx2w1pi1iyh";
