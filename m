From: "BadDecisionsAlex" <alex.ameen.tx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.ez_setup: init at 0.9.0
Date: Wed, 19 Jun 2019 21:31:25 +0000
Message-ID: <63538.patch.931a269f8ea8@nixpkgs.nixlore.dev>
In-Reply-To: <63538@nixpkgs.nixlore.dev>
References: <63538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63538/commits/931a269f8ea87b2d85d82eed267bff36c05cc1cf
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added rec
---
 .../python-modules/ez_setup/default.nix       | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/ez_setup/default.nix

diff --git a/pkgs/development/python-modules/ez_setup/default.nix b/pkgs/development/python-modules/ez_setup/default.nix
new file mode 100644
index 000000000000..f49d7468de2b
--- /dev/null
+++ b/pkgs/development/python-modules/ez_setup/default.nix
@@ -0,0 +1,23 @@
+{ stdenv
+, fetchPypi
+, buildPythonPackage
+}:
+buildPythonPackage rec {
+
+  pname = "ez_setup";
+  version = "0.9";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "303c5b17d552d1e3fb0505d80549f8579f557e13d8dc90e5ecef3c07d7f58642";
+  };
+
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/ActiveState/ez_setup";
+    license = licenses.psfl;
+    description = "Yet another Python setup tool.";
+  };
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b693d5578cf3..e05558349441 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1988,6 +1988,8 @@ in {
 
   ezdxf = callPackage ../development/python-modules/ezdxf {};
 
+  ez_setup = callPackage ../development/python-modules/ez_setup { };
+
   facebook-sdk = callPackage ../development/python-modules/facebook-sdk { };
 
   face_recognition = callPackage ../development/python-modules/face_recognition { };
