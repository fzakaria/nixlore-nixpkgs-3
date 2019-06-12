From: "Daniel Vianna" <dmlvianna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/25] pytest-watch: remove pythonPackages
Date: Wed, 12 Jun 2019 02:04:44 +0000
Message-ID: <63007.patch.9903f218856b@nixpkgs.nixlore.dev>
In-Reply-To: <63007@nixpkgs.nixlore.dev>
References: <63007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63007/commits/9903f218856bcba2d318227ac144b46d940990d1
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-watch/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-watch/default.nix b/pkgs/development/python-modules/pytest-watch/default.nix
index 206385b9b4f7..bf442ea38e18 100644
--- a/pkgs/development/python-modules/pytest-watch/default.nix
+++ b/pkgs/development/python-modules/pytest-watch/default.nix
@@ -15,9 +15,10 @@ buildPythonPackage rec {
     sha256 = "06136f03d5b361718b8d0d234042f7b2f203910d8568f63df2f866b547b3d4b9";
   };
 
-  doCheck = true;
-  buildInputs = with pythonPackages; [ pytest ];
-  propagatedBuildInputs = with pythonPackages; [ colorama docopt watchdog ];
+  # No Tests
+  doCheck = false;
+  buildInputs = [ pytest ];
+  propagatedBuildInputs = [ colorama docopt watchdog ];
   
   meta = with lib; {
     homepage = "https://github.com/joeyespo/pytest-watch";
