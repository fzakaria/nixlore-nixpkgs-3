From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python3Packages.bacpypes3: 0.2.0 -> 0.2.2
Date: Fri, 01 Jan 2027 23:56:10 +0000
Message-ID: <610364.patch.b94635b1271a@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364/commits/b94635b1271aa0d4d46fae9f447f4efeb6287225
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/JoelBender/bacpypes3/releases/tag/v0.2.2
---
 pkgs/development/python-modules/bacpypes3/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bacpypes3/default.nix b/pkgs/development/python-modules/bacpypes3/default.nix
index 39aba0e9dd35..0a36e1837f5e 100644
--- a/pkgs/development/python-modules/bacpypes3/default.nix
+++ b/pkgs/development/python-modules/bacpypes3/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bacpypes3";
-  version = "0.2.0";
+  version = "0.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JoelBender";
     repo = "bacpypes3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Abh/d1X04ujhZ014A03pYk8yez/Rs50w64ULqnX78VE=";
+    hash = "sha256-F1PnJk5XtoHXeh5aKqTFdtEubUhJptUIun70c2tFWtw=";
   };
 
   build-system = [ hatchling ];
@@ -52,6 +52,13 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "bacpypes3" ];
 
+  disabledTests = [
+    # Tests require WS connection
+    "test_object_type_errors"
+    "test_rejected_certificate_raises_tls_alert"
+    "test_rejected_certificate_in_ready"
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
