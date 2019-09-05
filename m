From: "Colin L Rice" <colin@daedrum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/31] all-packages: use go 1.12 for cockroachdb
Date: Thu, 05 Sep 2019 11:00:57 +0000
Message-ID: <68135.patch.eec1a1345f94@nixpkgs.nixlore.dev>
In-Reply-To: <68135@nixpkgs.nixlore.dev>
References: <68135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68135/commits/eec1a1345f94b2a512dbe666729b090e60eddc2f
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17226d2c0bbe..5f4f7dc34ad7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15561,7 +15561,9 @@ in
 
   cpustat = callPackage ../os-specific/linux/cpustat { };
 
-  cockroachdb = callPackage ../servers/sql/cockroachdb { };
+  cockroachdb = callPackage ../servers/sql/cockroachdb {
+    buildGoPackage = buildGo112Package;
+  };
 
   conky = callPackage ../os-specific/linux/conky ({
     lua = lua5_3_compat;
