From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pythonPackages.django_classytags: clarify why tests are disabled
Date: Wed, 24 Oct 2018 12:19:22 +0000
Message-ID: <49003.patch.e1ff8dc5dfdf@nixpkgs.nixlore.dev>
In-Reply-To: <49003@nixpkgs.nixlore.dev>
References: <49003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49003/commits/e1ff8dc5dfdf39f1cb411fe4274b74ef8c85fa96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django_classytags/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django_classytags/default.nix b/pkgs/development/python-modules/django_classytags/default.nix
index 3de7412462b8..d3ed0fd18410 100644
--- a/pkgs/development/python-modules/django_classytags/default.nix
+++ b/pkgs/development/python-modules/django_classytags/default.nix
@@ -15,8 +15,8 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ django ];
 
-  # tests appear to be broken on 0.8.0 at least
-  doCheck = ( version != "0.8.0" );
+  # pypi version doesn't include runtest.py, needed to run tests
+  doCheck = false;
 
   meta = with stdenv.lib; {
     description = "Class based template tags for Django";
