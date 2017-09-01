From: "Peter Marheine" <peter@taricorp.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/23] flask: 0.12 -> 0.12.2
Date: Fri, 01 Sep 2017 16:39:50 +0000
Message-ID: <28858.patch.06f5827af6a0@nixpkgs.nixlore.dev>
In-Reply-To: <28858@nixpkgs.nixlore.dev>
References: <28858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28858/commits/06f5827af6a07e10c2ed81198e0b7e10210de8c3
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7637095beee9..a14201820a2b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9631,12 +9631,13 @@ in {
     };
   };
 
-  flask = buildPythonPackage {
-    name = "flask-0.12";
+  flask = buildPythonPackage rec {
+    name = "flask-${version}";
+    version = "0.12.2";
 
     src = pkgs.fetchurl {
-      url = "mirror://pypi/F/Flask/Flask-0.12.tar.gz";
-      sha256 = "12yasybryp33rdchsqgckf15zj4pjfam7ly5spmn2sijpv6h7s4k";
+      url = "mirror://pypi/F/Flask/Flask-${version}.tar.gz";
+      sha256 = "1hfs2jr2m5lr51xd4gblb28rncd0xrpycz6c07cyqsbv4dhl9x29";
     };
 
     propagatedBuildInputs = with self; [ itsdangerous click werkzeug jinja2 ];
