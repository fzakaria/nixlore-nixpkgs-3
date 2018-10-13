From: "Paul Peregud" <paulperegud@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] py-solc: disable tests
Date: Sat, 13 Oct 2018 16:02:16 +0000
Message-ID: <48323.patch.43ee2c757252@nixpkgs.nixlore.dev>
In-Reply-To: <48323@nixpkgs.nixlore.dev>
References: <48323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48323/commits/43ee2c757252c388502eed246aa223bed65850c5
X-GitHub-Login: paulperegud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-solc/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/py-solc/default.nix b/pkgs/development/python-modules/py-solc/default.nix
index 2471ffa8c6d5..2af7f7acbec3 100644
--- a/pkgs/development/python-modules/py-solc/default.nix
+++ b/pkgs/development/python-modules/py-solc/default.nix
@@ -16,7 +16,9 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ solc semantic-version ];
 
-  doCheck = true;
+  # checks are disabled because test suite seem to be broken:
+  # see here: https://github.com/ethereum/py-solc/issues/60
+  doCheck = false;
 
   meta = with lib; {
     description = "Python wrapper around the solc binary";
