From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] python3Packages.pythonegardia: patch version
Date: Fri, 01 Jan 2027 23:23:18 +0000
Message-ID: <610352.patch.962f1e225f59@nixpkgs.nixlore.dev>
In-Reply-To: <610352@nixpkgs.nixlore.dev>
References: <610352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610352/commits/962f1e225f599c37051694ef8a6b9bc39facb090
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pythonegardia/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pythonegardia/default.nix b/pkgs/development/python-modules/pythonegardia/default.nix
index 9c3c568c895a..57ec1268cdc6 100644
--- a/pkgs/development/python-modules/pythonegardia/default.nix
+++ b/pkgs/development/python-modules/pythonegardia/default.nix
@@ -17,6 +17,11 @@ buildPythonPackage rec {
     hash = "sha256-lQ/7tH74MllwFe2kF5OcYSb4rQd+yJU1W6ztG4Z6Y0U=";
   };
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "version='1.0.51'," "version='${version}',"
+  '';
+
   propagatedBuildInputs = [ requests ];
 
   # Project has no tests, only two test file for manual interaction
