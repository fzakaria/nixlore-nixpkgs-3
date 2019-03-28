From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] pythonPackages.rabbitypy: nitpicks
Date: Thu, 28 Mar 2019 17:59:39 +0000
Message-ID: <58498.patch.b2b2ff737829@nixpkgs.nixlore.dev>
In-Reply-To: <58498@nixpkgs.nixlore.dev>
References: <58498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58498/commits/b2b2ff737829355da4284d7aebfbedd84adfdb90
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d63071622931013ec5b71244ac4de4cf576c74e6)
---
 pkgs/development/python-modules/rabbitpy/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rabbitpy/default.nix b/pkgs/development/python-modules/rabbitpy/default.nix
index a45713721312..7406faca6014 100644
--- a/pkgs/development/python-modules/rabbitpy/default.nix
+++ b/pkgs/development/python-modules/rabbitpy/default.nix
@@ -14,12 +14,11 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "gmr";
     repo = pname;
-    rev = "${version}";
+    rev = version;
     sha256 = "0fd80zlr4p2sh77rxyyfi9l0h2zqi2csgadr0rhnpgpqsy10qck6";
   };
 
   propagatedBuildInputs = [ pamqp ];
-  doCheck = true;
   checkInputs = [ mock nose ];
 
   checkPhase = ''
