From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-ruff: use finalAttrs
Date: Mon, 28 Dec 2026 18:28:07 +0000
Message-ID: <608601.patch.d6ba2414995e@nixpkgs.nixlore.dev>
In-Reply-To: <608601@nixpkgs.nixlore.dev>
References: <608601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608601/commits/d6ba2414995e3138282a3400b9940793ef88ce12
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-ruff/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-ruff/default.nix b/pkgs/development/python-modules/pytest-ruff/default.nix
index c79eb1178206..153065f14a39 100644
--- a/pkgs/development/python-modules/pytest-ruff/default.nix
+++ b/pkgs/development/python-modules/pytest-ruff/default.nix
@@ -16,7 +16,7 @@
   pytest-mock,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pytest-ruff";
   version = "0.5";
   pyproject = true;
@@ -24,7 +24,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "businho";
     repo = "pytest-ruff";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-fwtubbTRvPMSGhylP3H5zhIwHdeWeTbvxZY5doM+tvw=";
   };
 
@@ -48,8 +48,8 @@ buildPythonPackage rec {
   meta = {
     description = "Pytest plugin to run ruff";
     homepage = "https://github.com/businho/pytest-ruff";
-    changelog = "https://github.com/businho/pytest-ruff/releases/tag/${src.tag}";
+    changelog = "https://github.com/businho/pytest-ruff/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ baloo ];
   };
-}
+})
