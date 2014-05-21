From: "Jussi Maki" <jussi.maki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ansible: add package
Date: Wed, 21 May 2014 07:43:52 +0000
Message-ID: <2711.patch.0ebc2e75f130@nixpkgs.nixlore.dev>
In-Reply-To: <2711@nixpkgs.nixlore.dev>
References: <2711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2711/commits/0ebc2e75f130048e6e4aad99cce5ff467412f3cf
X-GitHub-Login: joamaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/ansible/default.nix | 27 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/system/ansible/default.nix

diff --git a/pkgs/tools/system/ansible/default.nix b/pkgs/tools/system/ansible/default.nix
new file mode 100644
index 000000000000..4d12801b87ad
--- /dev/null
+++ b/pkgs/tools/system/ansible/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, pythonPackages, fetchurl, python }:
+
+pythonPackages.buildPythonPackage rec {
+  name = "ansible-1.6.1";
+  namePrefix = "";
+
+  src = fetchurl {
+    url = "https://github.com/ansible/ansible/archive/v1.6.1.tar.gz";
+    sha256 = "1iz1q2h0zll4qsxk0pndc59knasw663kv53sm21q57qz7lf30q9z";
+  };
+
+  prePatch = ''
+    sed -i "s,\/usr\/share\/ansible\/,$out/share/ansible," lib/ansible/constants.py 
+  '';
+
+  doCheck = false;
+
+  pythonPath = with pythonPackages; [
+    paramiko jinja2 pyyaml httplib2
+  ];
+
+  meta = {
+    homepage = "http://www.ansible.com";
+    description = "Ansible simple automation tool";
+    license = "GPLv3";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70cab717c169..cdabeae8420a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11046,5 +11046,7 @@ let
   # Attributes for backward compatibility.
   adobeReader = adobe-reader;
 
+  ansible = callPackage ../tools/system/ansible { };
+
 
 }; in self; in pkgs
