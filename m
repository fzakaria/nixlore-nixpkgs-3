From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python3Packages.tf-keras: pin to 2.22.0 as 2.22.1 was not released
Date: Thu, 05 Nov 2026 21:30:45 +0000
Message-ID: <583792.patch.81e536f0109d@nixpkgs.nixlore.dev>
In-Reply-To: <583792@nixpkgs.nixlore.dev>
References: <583792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583792/commits/81e536f0109df4e63c29d78bf37a1b7b85aaf2ed
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tf-keras/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tf-keras/default.nix b/pkgs/development/python-modules/tf-keras/default.nix
index bbcc54a9e22d..9c4618bd15d0 100644
--- a/pkgs/development/python-modules/tf-keras/default.nix
+++ b/pkgs/development/python-modules/tf-keras/default.nix
@@ -18,7 +18,8 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tf-keras";
-  inherit (tensorflow) version;
+  # inherit (tensorflow) version;
+  version = "2.22.0"; # TODO: no tags yet for 2.22.1
   pyproject = true;
 
   src = fetchPypi {
