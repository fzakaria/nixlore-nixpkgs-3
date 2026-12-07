From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/67] rocmPackages_10.hip-common: 7.2.4 -> 10.0
Date: Mon, 07 Dec 2026 13:04:54 +0000
Message-ID: <598757.patch.5ba00ebdaed5@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/5ba00ebdaed5ba9ed9bcddb9518e899d923dfc0b
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130454.3OV4VM6G3TRde3cvKxcGQYkPZoXUgQ0IqzIGh-Eez6o@z>

---
 pkgs/development/rocm-modules/10/default.nix            | 2 +-
 pkgs/development/rocm-modules/10/hip-common/default.nix | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index 6a7c212f9fea..ebfde23f937f 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -67,7 +67,7 @@ let
 
       #  roctracer = self.callPackage ./roctracer { };
 
-      #  hip-common = self.callPackage ./hip-common { };
+      hip-common = self.callPackage ./hip-common { };
 
       #  clr = self.callPackage ./clr { };
     }
diff --git a/pkgs/development/rocm-modules/10/hip-common/default.nix b/pkgs/development/rocm-modules/10/hip-common/default.nix
index f2415ab549c3..973fd6fd11a1 100644
--- a/pkgs/development/rocm-modules/10/hip-common/default.nix
+++ b/pkgs/development/rocm-modules/10/hip-common/default.nix
@@ -7,17 +7,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hip-common";
-  version = "7.2.4";
+  version = "10.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-systems";
-    tag = "rocm-${finalAttrs.version}";
+    tag = "therock-${finalAttrs.version}";
     sparseCheckout = [
       "projects/hip"
       "shared"
     ];
-    hash = "sha256-orfTXKjcZJ5E73cmXEyltZVYhCQo8FLExVHM3J/rqUM=";
+    hash = "sha256-v30H6y9zgB5B2AzlxJsKu0mbJMxpi3q45bc3+pbbB8M=";
   };
   sourceRoot = "${finalAttrs.src.name}/projects/hip";
 
