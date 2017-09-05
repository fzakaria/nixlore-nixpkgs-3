From: "SLNOS" <anonymous@wired>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] pythonPackages: pafy: 0.5.2 -> 0.5.3.1-20170711
Date: Tue, 05 Sep 2017 11:35:06 +0000
Message-ID: <29017.patch.85b9d8cf5e71@nixpkgs.nixlore.dev>
In-Reply-To: <29017@nixpkgs.nixlore.dev>
References: <29017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29017/commits/85b9d8cf5e71cf1be8f741f84fd4e434bb82f24b
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating to development revision because YouTube broke 0.5.3.1.
---
 .../python-modules/pafy/default.nix           | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 22 +---------------
 2 files changed, 26 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/development/python-modules/pafy/default.nix

diff --git a/pkgs/development/python-modules/pafy/default.nix b/pkgs/development/python-modules/pafy/default.nix
new file mode 100644
index 000000000000..018f9c6a13ef
--- /dev/null
+++ b/pkgs/development/python-modules/pafy/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, buildPythonPackage, fetchFromGitHub, youtube-dl }:
+
+buildPythonPackage rec {
+  name = "pafy-${version}";
+  version = "0.5.3.1-20170711";
+
+  src = fetchFromGitHub {
+    owner = "mps-youtube";
+    repo = "pafy";
+    rev = "7db06bd9e11eb80e4d3eb31528f8bd3de9360d2c";
+    sha256 = "11d36h274cvwgncmmshr6p8mys8n3wg1jzb8z9r165sh3zrzxxh4";
+  };
+
+  propagatedBuildInputs = [ youtube-dl ];
+
+  # No tests included in archive
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "A library to download YouTube content and retrieve metadata";
+    homepage = src.meta.homepage;
+    license = licenses.lgpl3Plus;
+    maintainers = with maintainers; [ odi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cc7a12e875e2..320de24c9a55 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -26677,27 +26677,7 @@ EOF
     };
   };
 
-  pafy = buildPythonPackage rec {
-    name = "pafy-${version}";
-    version = "0.5.2";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/p/pafy/${name}.tar.gz";
-      sha256 = "1ckvrypyvb7jbqlgwdz0y337ajagjv7dgxyns326nqwypn1wpq0i";
-    };
-
-    # No tests included in archive
-    doCheck = false;
-
-    propagatedBuildInputs = with self; [ youtube-dl ];
-
-    meta = with stdenv.lib; {
-      description = "A library to download YouTube content and retrieve metadata";
-      homepage = http://np1.github.io/pafy/;
-      license = licenses.lgpl3Plus;
-      maintainers = with maintainers; [ odi ];
-    };
-  };
+  pafy = callPackage ../development/python-modules/pafy { };
 
   suds = buildPythonPackage rec {
     name = "suds-0.4";
