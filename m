From: "Fridella Nythell" <git@frdl.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mdformat-frontmatter: 2.0.10 -> 2.3.0
Date: Sat, 26 Dec 2026 23:59:40 +0000
Message-ID: <607819.patch.5bdf370b212a@nixpkgs.nixlore.dev>
In-Reply-To: <607819@nixpkgs.nixlore.dev>
References: <607819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607819/commits/5bdf370b212a5242ddae4f54edf95b93211797aa
X-GitHub-Login: fdnt7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mdformat-frontmatter/default.nix       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mdformat-frontmatter/default.nix b/pkgs/development/python-modules/mdformat-frontmatter/default.nix
index 8cb60804f62a..28e8e000406e 100644
--- a/pkgs/development/python-modules/mdformat-frontmatter/default.nix
+++ b/pkgs/development/python-modules/mdformat-frontmatter/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 
   # build-system
-  flit-core,
+  hatchling,
 
   # dependencies
   mdformat,
@@ -17,17 +17,17 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mdformat-frontmatter";
-  version = "2.0.10";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "butler54";
     repo = "mdformat-frontmatter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-snW9L9vnRHjNchhWZ5sIrn1r4piEYJeKQwib/4rarOo=";
+    hash = "sha256-qFHYU49jiJaxJxxv84RUcdo6ktbwfnJMowLTIvVAw+I=";
   };
 
-  build-system = [ flit-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     mdformat
