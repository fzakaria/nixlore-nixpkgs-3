From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-vcache: 3.2.0 -> 3.4.0
Date: Sun, 06 Dec 2026 23:42:51 +0000
Message-ID: <598507.patch.bd18cea92fb4@nixpkgs.nixlore.dev>
In-Reply-To: <598507@nixpkgs.nixlore.dev>
References: <598507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598507/commits/bd18cea92fb45fa50a2e57e3883ad8541e375e5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-vcache/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-vcache/default.nix b/pkgs/development/python-modules/django-vcache/default.nix
index b23a592c357c..a3bfbc5cd505 100644
--- a/pkgs/development/python-modules/django-vcache/default.nix
+++ b/pkgs/development/python-modules/django-vcache/default.nix
@@ -14,19 +14,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django-vcache";
-  version = "3.2.0";
+  version = "3.4.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "glitchtip";
     repo = "django-vcache";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KLA6Jel/+XTAECd22+TComo51RFZLvPqbOeVn/1VTO4=";
+    hash = "sha256-zrxzW2kAcnq7WhQg7TLkWHtsVXrJgJ+xNjOuMJtpAYE=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-YgOLIwqdjERf7krNx49gP5L8M07+oqtor2yT/AQ0y34=";
+    hash = "sha256-qaBKNg7l2tYhNo2e/1UNR3YnlRsumXwUf3LEtTUz3Jk=";
   };
 
   build-system = [ hatchling ];
