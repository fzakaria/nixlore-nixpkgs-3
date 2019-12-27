From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zkg: init at 2.0.7
Date: Fri, 27 Dec 2019 22:01:03 +0000
Message-ID: <76589.patch.20b94019d09f@nixpkgs.nixlore.dev>
In-Reply-To: <76589@nixpkgs.nixlore.dev>
References: <76589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76589/commits/20b94019d09ffc0568487f50c18935d051714dd4
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A package manager for Zeek.

Homepage: https://github.com/zeek/package-manager
---
 pkgs/tools/package-management/zkg/default.nix | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/tools/package-management/zkg/default.nix

diff --git a/pkgs/tools/package-management/zkg/default.nix b/pkgs/tools/package-management/zkg/default.nix
new file mode 100644
index 000000000000..31dc2db14654
--- /dev/null
+++ b/pkgs/tools/package-management/zkg/default.nix
@@ -0,0 +1,25 @@
+{ lib, python3Packages, btest }:
+
+with python3Packages;
+buildPythonApplication rec {
+  pname = "zkg";
+  version = "2.0.7";
+  format = "wheel";
+
+  src = fetchPypi {
+    inherit pname version format;
+    sha256 = "1z4xf650nsd74xs8yddqpj60wp92b2yyw9sp3qy07as98ppzgr2w";
+  };
+
+  propagatedBuildInputs = [ GitPython semantic-version configparser btest ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "The Zeek package manager";
+    homepage = "https://docs.zeek.org/projects/package-manager/";
+    license = "University of Illinois/NCSA Open Source License";
+    maintainers = [ maintainers.tobim ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3f765490aebc..15a49d8c5faa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2975,6 +2975,8 @@ in
 
   zeek = callPackage ../applications/networking/ids/zeek { };
 
+  zkg = callPackage ../tools/package-management/zkg { };
+
   zzuf = callPackage ../tools/security/zzuf { };
 
   ### DEVELOPMENT / EMSCRIPTEN
