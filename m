From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python2Packages.ihatemoney: fix python2 test deps
Date: Thu, 09 Jan 2020 19:36:23 +0000
Message-ID: <77386.patch.a5a87df0687f@nixpkgs.nixlore.dev>
In-Reply-To: <77386@nixpkgs.nixlore.dev>
References: <77386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77386/commits/a5a87df0687f7e8ef0c7af5e2c4c54e55cc96ec1
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ihatemoney/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ihatemoney/default.nix b/pkgs/development/python-modules/ihatemoney/default.nix
index e37dfe80e580..5df5e6b18cd2 100644
--- a/pkgs/development/python-modules/ihatemoney/default.nix
+++ b/pkgs/development/python-modules/ihatemoney/default.nix
@@ -1,4 +1,4 @@
-{ buildPythonPackage, lib, fetchFromGitHub, nixosTests
+{ buildPythonPackage, lib, fetchFromGitHub, isPy27, nixosTests
 , alembic
 , aniso8601
 , Babel
@@ -20,6 +20,7 @@
 , jinja2
 , Mako
 , markupsafe
+, mock
 , python-dateutil
 , pytz
 , six
@@ -74,7 +75,7 @@ buildPythonPackage rec {
 
   checkInputs = [
     flask_testing
-  ];
+  ] ++ lib.optionals isPy27 [ mock ];
 
   passthru.tests = {
     inherit (nixosTests) ihatemoney;
