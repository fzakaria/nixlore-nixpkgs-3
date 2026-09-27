From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.phonors: 0.5.0 -> 0.10.0
Date: Sun, 27 Sep 2026 12:22:59 +0000
Message-ID: <567467.patch.3d7c9efa4b01@nixpkgs.nixlore.dev>
In-Reply-To: <567467@nixpkgs.nixlore.dev>
References: <567467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567467/commits/3d7c9efa4b0165b95cc12cd273b77c4e0b403fe6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/phonors/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/phonors/default.nix b/pkgs/development/python-modules/phonors/default.nix
index db27c5f0d1b2..986a449fc7c8 100644
--- a/pkgs/development/python-modules/phonors/default.nix
+++ b/pkgs/development/python-modules/phonors/default.nix
@@ -10,19 +10,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "phonors";
-  version = "0.5.0";
+  version = "0.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "phonopy";
     repo = "phonors";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XEQcvmZ/eA7k4fBkDz9DleC7mpwQAmaG5WysDRugSlc=";
+    hash = "sha256-zmgLHaRmSHRksjnc7c6pP8H9SzNfrXSGjINSRvxOFaQ=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-TjbJpIut6Ag2PI17dgsn4Hc/7xYj8xYj4kNXSV8Akg8=";
+    hash = "sha256-nICI2dbtCj2eC+oBi1S+p0rj1Gkj/qHj5Dsojx+vq9w=";
   };
 
   build-system = [
