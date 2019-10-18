From: "edef" <edef@edef.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.pgsanity: add missing postgresql checkInput
Date: Fri, 18 Oct 2019 12:35:31 +0000
Message-ID: <71340.patch.a7aa69c8bf31@nixpkgs.nixlore.dev>
In-Reply-To: <71340@nixpkgs.nixlore.dev>
References: <71340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71340/commits/a7aa69c8bf31d6f7731ccd94c8939658ccee67f3
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pgsanity/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pgsanity/default.nix b/pkgs/development/python-modules/pgsanity/default.nix
index c6fa96bccf79..2e3bf29a9a97 100644
--- a/pkgs/development/python-modules/pgsanity/default.nix
+++ b/pkgs/development/python-modules/pgsanity/default.nix
@@ -17,6 +17,7 @@ buildPythonPackage rec {
     ${python.interpreter} -m unittest discover -s test
   '';
 
+  checkInputs = [ postgresql ];
   propagatedBuildInputs = [ postgresql ];
 
   meta = with stdenv.lib; {
