From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: npyscreen: init at 4.10.5
Date: Wed, 06 Nov 2019 22:38:37 +0000
Message-ID: <72948.patch.76f6b6b15abb@nixpkgs.nixlore.dev>
In-Reply-To: <72948@nixpkgs.nixlore.dev>
References: <72948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72948/commits/76f6b6b15abb07310a0ac4136053da4a0f69b82a
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/npyscreen/default.nix      | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/npyscreen/default.nix

diff --git a/pkgs/development/python-modules/npyscreen/default.nix b/pkgs/development/python-modules/npyscreen/default.nix
new file mode 100644
index 000000000000..4f5f3b1f1a8e
--- /dev/null
+++ b/pkgs/development/python-modules/npyscreen/default.nix
@@ -0,0 +1,24 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "npyscreen";
+  version = "4.10.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0vhjwn0dan3zmffvh80dxb4x67jysvvf1imp6pk4dsfslpwy0bk2";
+  };
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://npyscreen.readthedocs.io/";
+    description = "python widget library and application framework for programming terminal or console applications";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ "0x4A6F" ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8d9cd6d8a66b..ebb9149b590d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -811,6 +811,8 @@ in {
 
   nltk = callPackage ../development/python-modules/nltk { };
 
+  npyscreen = callPackage ../development/python-modules/npyscreen { };
+
   ntlm-auth = callPackage ../development/python-modules/ntlm-auth { };
 
   nvchecker = callPackage ../development/python-modules/nvchecker { };
