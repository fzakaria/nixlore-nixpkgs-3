From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] litecli: fix tests
Date: Mon, 07 Jan 2019 17:59:21 +0000
Message-ID: <53585.patch.f3fe429d445a@nixpkgs.nixlore.dev>
In-Reply-To: <53585@nixpkgs.nixlore.dev>
References: <53585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53585/commits/f3fe429d445aecfc7cc3f80f1fed01e77012f668
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/database/litecli/default.nix         | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/database/litecli/default.nix b/pkgs/development/tools/database/litecli/default.nix
index c878aa1c905c..cbf1af440575 100644
--- a/pkgs/development/tools/database/litecli/default.nix
+++ b/pkgs/development/tools/database/litecli/default.nix
@@ -13,6 +13,12 @@ python3Packages.buildPythonApplication rec {
     sha256 = "0s5a6r5q09144cc5169snwis5i2jrh3z2g4mw9wi2fsjxyhgpwq5";
   };
 
+  # fixes tests https://github.com/dbcli/litecli/pull/53
+  postPatch = ''
+    substituteInPlace litecli/main.py \
+      --replace 'except FileNotFoundError:' 'except (FileNotFoundError, OSError):'
+  '';
+
   propagatedBuildInputs = with python3Packages; [
     cli-helpers
     click
@@ -22,8 +28,16 @@ python3Packages.buildPythonApplication rec {
     sqlparse
   ];
 
-  #Checks are failing due to missing TTY, which won't exist.
-  doCheck = false;
+  checkInputs = with python3Packages; [
+    pytest
+    mock
+  ];
+
+  preCheck = ''
+    export XDG_CONFIG_HOME=$TMP
+    # add missing file
+    echo "litecli is awesome!" > tests/test.txt
+  '';
 
   meta = with lib; {
     description = "Command-line interface for SQLite";
