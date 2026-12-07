From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/67] rocmPackages_10.rocm-tests: enable for 10.0
Date: Mon, 07 Dec 2026 13:04:56 +0000
Message-ID: <598757.patch.0d7d9563b2e9@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/0d7d9563b2e982f1a16c24d8084567a2302ed770
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130456.lVXOlkKEna2z-vIKQ8bVhw0W--m6Ur5_vzwZ7spc6fA@z>

---
 pkgs/development/rocm-modules/10/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 9e7cff60d417..8f69299e7762 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -250,9 +250,9 @@ let
       #  rocmPackages = self;
       #};
 
-      #rocm-tests = self.callPackage ./rocm-tests {
-      #  rocmPackages = self;
-      #};
+      rocm-tests = self.callPackage ./rocm-tests {
+        rocmPackages = self;
+      };
     }
     ## legacy aliases ##
     // lib.optionalAttrs config.allowAliases {
