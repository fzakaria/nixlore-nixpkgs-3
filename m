From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynzb: drop
Date: Sun, 09 Aug 2026 02:43:05 +0000
Message-ID: <550675.patch.4c185a79eef2@nixpkgs.nixlore.dev>
In-Reply-To: <550675@nixpkgs.nixlore.dev>
References: <550675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550675/commits/4c185a79eef280daf0fb39a56ca11bc1283b3065
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pynzb/default.nix          | 31 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 33 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pynzb/default.nix

diff --git a/pkgs/development/python-modules/pynzb/default.nix b/pkgs/development/python-modules/pynzb/default.nix
deleted file mode 100644
index 33127f9d2f3d..000000000000
--- a/pkgs/development/python-modules/pynzb/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  python,
-}:
-
-buildPythonPackage rec {
-  pname = "pynzb";
-  version = "0.1.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-BzWziJoRdLu2VBjuUDYp0/Xkpj8EsW9G/7oYJT7D7xc=";
-  };
-
-  checkPhase = ''
-    ${python.interpreter} -m unittest -s pynzb -t .
-  '';
-
-  # Can't get them working
-  doCheck = false;
-
-  meta = {
-    homepage = "https://github.com/ericflo/pynzb";
-    description = "Unified API for parsing NZB files";
-    license = lib.licenses.bsd3;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index cbea43fce52a..9bae3f984fe8 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -623,6 +623,7 @@ mapAliases {
   pymystem3 = throw "'pymystem3' has been removed because it is broken and unmaintained"; # Added 2026-04-19
   pynotifier = py-notifier; # Added 2026-07-27
   pynslookup = throw "'pynslookup' has been renamed to 'nslookup'"; # Added 2026-08-10
+  pynzb = throw "'pynzb' has been removed because it was unmaintained upstream"; # Added 2026-08-09
   pyobject = throw "'pyobject' has been removed because it was only supporting python 2"; # Added 2026-01-24
   pyosmium = warnAlias "'pyosmium' has been renamed to 'osmium'" osmium; # Added 2026-07-27
   pyosohotwaterapi = throw "'pyosohotwaterapi' has been renamed to 'pyosoenergyapi'"; # Added 2026-09-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7cf933c96562..f0392068e7c1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16084,8 +16084,6 @@ self: super: with self; {
 
   pynx584 = callPackage ../development/python-modules/pynx584 { };
 
-  pynzb = callPackage ../development/python-modules/pynzb { };
-
   pynzbgetapi = callPackage ../development/python-modules/pynzbgetapi { };
 
   pyobihai = callPackage ../development/python-modules/pyobihai { };
