From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] prometheus-dnssec-exporter: set version in package
Date: Thu, 31 Dec 2026 08:25:12 +0000
Message-ID: <609743.patch.6d8beece6b99@nixpkgs.nixlore.dev>
In-Reply-To: <609743@nixpkgs.nixlore.dev>
References: <609743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609743/commits/6d8beece6b99b45f4345fba0a263cd97313305b5
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix b/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix
index 9014d4e7f631..55d7ae68bfb8 100644
--- a/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-dnssec-exporter/package.nix
@@ -16,7 +16,10 @@ buildGoModule (finalAttrs: {
     hash = "sha256-gAZYhkIQFUrYQ4O0TYaoaoOAX1nlAvBazFrzX4fJKZI=";
   };
 
-  ldflags = [ "-s" ];
+  ldflags = [
+    "-s"
+    "-X=main.version=${finalAttrs.version}"
+  ];
 
   vendorHash = "sha256-i5q8S29gkIdrf5EqGkZEYYEvG27hKAu2ydGbtwxUH7o=";
 
