From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] python3Packages.ihatemoney: disable on python2
Date: Sat, 11 Apr 2020 19:46:50 +0000
Message-ID: <85023.patch.4b819d443c3a@nixpkgs.nixlore.dev>
In-Reply-To: <85023@nixpkgs.nixlore.dev>
References: <85023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85023/commits/4b819d443c3a160aa2fe1bafad120045c7ad0c38
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it does not build and is not supported according to setup.cfg
---
 pkgs/development/python-modules/ihatemoney/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ihatemoney/default.nix b/pkgs/development/python-modules/ihatemoney/default.nix
index 0dff8ac7f96d..68a8b85a4ed1 100644
--- a/pkgs/development/python-modules/ihatemoney/default.nix
+++ b/pkgs/development/python-modules/ihatemoney/default.nix
@@ -21,7 +21,6 @@
 , jinja2
 , Mako
 , markupsafe
-, mock
 , python-dateutil
 , pytz
 , six
@@ -44,6 +43,8 @@ buildPythonPackage rec {
     sha256 = "0d4vc6m0jkwlz9ly0hcjghccydvqbldh2jb8yzf94jrgkd5fd7k1";
   };
 
+  disabled = isPy27;
+
   patches = [
     # fix migration on postgresql
     # remove on next release
@@ -93,7 +94,7 @@ buildPythonPackage rec {
 
   checkInputs = [
     flask_testing
-  ] ++ lib.optionals isPy27 [ mock ];
+  ];
 
   passthru.tests = {
     inherit (nixosTests) ihatemoney;
