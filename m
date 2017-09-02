From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/64] ansible_2_2/ansible_2_1: switch to overrideDerivation for jinja2
Date: Sat, 02 Sep 2017 08:47:10 +0000
Message-ID: <28884.patch.8d015553d5c5@nixpkgs.nixlore.dev>
In-Reply-To: <28884@nixpkgs.nixlore.dev>
References: <28884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28884/commits/8d015553d5c5eca77b140b21608f34d07dff0496
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/ansible/2.1.nix | 4 ++--
 pkgs/tools/admin/ansible/2.2.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/ansible/2.1.nix b/pkgs/tools/admin/ansible/2.1.nix
index 5a20b5256076..d8400b66928a 100644
--- a/pkgs/tools/admin/ansible/2.1.nix
+++ b/pkgs/tools/admin/ansible/2.1.nix
@@ -7,7 +7,7 @@
 with pythonPackages;
 
 let
-  jinja = jinja2.override rec {
+  jinja = jinja2.overrideDerivation (old: rec {
     pname = "Jinja2";
     version = "2.8.1";
     name = "${pname}-${version}";
@@ -15,7 +15,7 @@ let
       url = "mirror://pypi/J/Jinja2/${name}.tar.gz";
       sha256 = "35341f3a97b46327b3ef1eb624aadea87a535b8f50863036e085e7c426ac5891";
     };
-  };
+  });
 
 in buildPythonPackage rec {
   pname = "ansible";
diff --git a/pkgs/tools/admin/ansible/2.2.nix b/pkgs/tools/admin/ansible/2.2.nix
index 528dbf0e97bc..3da3802e40ff 100644
--- a/pkgs/tools/admin/ansible/2.2.nix
+++ b/pkgs/tools/admin/ansible/2.2.nix
@@ -9,7 +9,7 @@ with pythonPackages;
 let
   # Shouldn't be needed anymore in next version
   # https://github.com/NixOS/nixpkgs/pull/22345#commitcomment-20718521
-  jinja = (jinja2.override rec {
+  jinja = jinja2.overrideDerivation (old: rec {
     pname = "Jinja2";
     version = "2.8.1";
     name = "${pname}-${version}";
