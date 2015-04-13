From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] plasma5_latest: build with kf58
Date: Mon, 13 Apr 2015 16:25:18 +0000
Message-ID: <7363.patch.1c3c6e7dbbae@nixpkgs.nixlore.dev>
In-Reply-To: <7363@nixpkgs.nixlore.dev>
References: <7363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7363/commits/1c3c6e7dbbae5d054f8fa6a7110d8ad303522067
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c8c90b71ee1c..ab31a8d216da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13014,7 +13014,7 @@ let
   plasma52 = recurseIntoAttrs (callPackage ../desktops/plasma-5.2 {
     kf5 = kf57;
   });
-  plasma5_latest = plasma52;
+  plasma5_latest = plasma52.override { kf5 = kf58; };
   plasma5_stable = plasma52;
 
   kde5 = kf5_stable // plasma5_stable // kdeApps_stable;
