From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langdetect-rs: 0.1.1 -> 0.1.2
Date: Tue, 29 Dec 2026 12:53:50 +0000
Message-ID: <608921.patch.b57c75a0ccb3@nixpkgs.nixlore.dev>
In-Reply-To: <608921@nixpkgs.nixlore.dev>
References: <608921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608921/commits/b57c75a0ccb3e230a11618fe866aa128d20f83c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langdetect-rs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/langdetect-rs/default.nix b/pkgs/development/python-modules/langdetect-rs/default.nix
index c19bb69a3796..1c6b9c1ec797 100644
--- a/pkgs/development/python-modules/langdetect-rs/default.nix
+++ b/pkgs/development/python-modules/langdetect-rs/default.nix
@@ -10,19 +10,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langdetect-rs";
-  version = "0.1.1";
+  version = "0.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SyntaxSpirits";
     repo = "langdetect-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-X/HnA3Kf+20RY7hL7ba6IH+CKtkkxSZ3UVBAvUHts5Y=";
+    hash = "sha256-LMgpcUr7Nplkb1q6UHSthcqoS745LX+ULAwkNCMXIRo=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-bO9BF+4G+jbT1u3RNxns01esHZgrVKUfgalJfdPvN70=";
+    hash = "sha256-byclVrvUStLfSd78hlvFbVyi852o0FC5z9uOS9pcIdw=";
   };
 
   buildAndTestSubdir = "bindings/python";
