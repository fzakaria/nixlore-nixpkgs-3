From: "Markus Schmidl" <markus.schmidl@mailbox.tu-dresden.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.pySMART_smartx: init at 0.3.10
Date: Thu, 10 Oct 2019 18:44:26 +0000
Message-ID: <70927.patch.9546fa2aa83e@nixpkgs.nixlore.dev>
In-Reply-To: <70927@nixpkgs.nixlore.dev>
References: <70927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70927/commits/9546fa2aa83e1acca4e208fd8de70f0b96c6c4e3
X-GitHub-Login: marenz2569
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pySMART_smartx/default.nix | 19 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/python-modules/pySMART_smartx/default.nix

diff --git a/pkgs/development/python-modules/pySMART_smartx/default.nix b/pkgs/development/python-modules/pySMART_smartx/default.nix
new file mode 100644
index 000000000000..be477c7a7850
--- /dev/null
+++ b/pkgs/development/python-modules/pySMART_smartx/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, buildPythonPackage, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "pySMART.smartx";
+  version = "0.3.10";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "16chrzqz3ykpkikfdi71z1g31hm8pij5gs9p6fsxjd6r3awxj1zr";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Fork for pySMART, bug fix and enhance.";
+    homepage    = https://github.com/smartxworks/pySMART;
+    license     = licenses.gpl2;
+    maintainers = [ maintainers.marenz ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 670a7179bad9..22a2f1fd91c1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1040,6 +1040,8 @@ in {
     inherit (pkgs) cmake qt5 ninja;
   });
 
+  pySMART_smartx = callPackage ../development/python-modules/pySMART_smartx { };
+
   shiboken2 = toPythonModule (callPackage ../development/python-modules/shiboken2 {
     inherit (pkgs) cmake qt5 llvmPackages;
   });
