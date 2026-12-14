From: "confus" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.devpi-ldap: 2.1.1-unstable-2026-01-22 -> 2.2.0
Date: Mon, 14 Dec 2026 16:26:02 +0000
Message-ID: <602380.patch.91ba8c8c417e@nixpkgs.nixlore.dev>
In-Reply-To: <602380@nixpkgs.nixlore.dev>
References: <602380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602380/commits/91ba8c8c417ee444e6c2ed65812ddff728472e3a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch back to tagged releases, the bulk update has the correct behavior
now.
Credit to sarahec for the review and suggestions.

(cherry picked from commit c34f213738c1b2a98cdf0aef139e09914415234f)
---
 pkgs/development/python-modules/devpi-ldap/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix
index b70a21907067..ce33fb20b6ac 100644
--- a/pkgs/development/python-modules/devpi-ldap/default.nix
+++ b/pkgs/development/python-modules/devpi-ldap/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "devpi-ldap";
-  version = "2.1.1-unstable-2026-01-22";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "devpi";
     repo = "devpi-ldap";
-    rev = "5846e66a9206079c16321bd0f65c565ebe32be5f";
-    hash = "sha256-2LpreWmG6WMRrc5L7ylSej5Ce6VhfNDAW2eoJ76D49o=";
+    tag = finalAttrs.version;
+    hash = "sha256-N9N6ipG05mUBuIi89t41FDJIi7KQ9fUigU/XsAnI1Rs=";
   };
 
   postPatch = ''
@@ -56,8 +56,6 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "devpi_ldap" ];
 
-  passthru.skipBulkUpdate = true; # avoid reversion to previous stable version
-
   meta = {
     description = "LDAP authentication for devpi-server";
     homepage = "https://github.com/devpi/devpi-ldap";
