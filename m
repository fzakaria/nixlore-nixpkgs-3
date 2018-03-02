From: "Xavier Naveira" <xavier.naveira@ooyala.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ansible: init at 1.9.4
Date: Fri, 02 Mar 2018 13:06:08 +0000
Message-ID: <36212.patch.7ebdeb02d0b5@nixpkgs.nixlore.dev>
In-Reply-To: <36212@nixpkgs.nixlore.dev>
References: <36212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36212/commits/7ebdeb02d0b50ab075bbb974bcd6b0a0f68802ba
X-GitHub-Login: xnaveira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix              |  1 +
 pkgs/tools/admin/ansible/1.9.nix | 51 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  1 +
 3 files changed, 53 insertions(+)
 create mode 100644 pkgs/tools/admin/ansible/1.9.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 642ecf0b6080..bbd987fe14f1 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -774,6 +774,7 @@
   wyvie = "Elijah Rum <elijahrum@gmail.com>";
   xaverdh = "Dominik Xaver Hörl <hoe.dom@gmx.de>";
   xeji = "xeji <xeji@cat3.de>";
+  xnaveira = "Xavier Naveira <xnaveira@gmail.com>";
   xnwdd = "Guillermo NWDD <nwdd+nixos@no.team>";
   xurei = "Olivier Bourdoux <olivier.bourdoux@gmail.com>";
   xvapx = "Marti Serra <marti.serra.coscollano@gmail.com>";
diff --git a/pkgs/tools/admin/ansible/1.9.nix b/pkgs/tools/admin/ansible/1.9.nix
new file mode 100644
index 000000000000..b0865af6d955
--- /dev/null
+++ b/pkgs/tools/admin/ansible/1.9.nix
@@ -0,0 +1,51 @@
+{ stdenv
+, fetchurl
+, fetchFromGitHub
+, pythonPackages
+, windowsSupport ? false
+}:
+
+with pythonPackages;
+
+let
+  jinja = jinja2.overridePythonAttrs (old: rec {
+    version = "2.8.1";
+    name = "${old.pname}-${version}";
+    src = fetchFromGitHub {
+      owner = "pallets";
+      repo = "jinja";
+      rev = version;
+      sha256 = "0m6g6fx6flxb6hrkw757mbx1gxyrmj50w27m2afdsvmvz0zpdi2a";
+    };
+  });
+in buildPythonPackage rec {
+  version = "1.9.4";
+  name = "ansible-${version}";
+  namePrefix = "";
+
+  src = fetchurl {
+    url = "https://releases.ansible.com/ansible/${name}.tar.gz";
+    sha256 = "1qvgzb66nlyc2ncmgmqhzdk0x0p2px09967p1yypf5czwjn2yb4p";
+  };
+
+  prePatch = ''
+    sed -i "s,/usr/,$out," lib/ansible/constants.py
+  '';
+
+  doCheck = false;
+  dontStrip = true;
+  dontPatchELF = true;
+  dontPatchShebangs = true;
+
+  propagatedBuildInputs = with pythonPackages; [
+    pycrypto jinja paramiko pyyaml httplib2 boto six netaddr dnspython
+  ] ++ stdenv.lib.optional windowsSupport pywinrm;
+
+  meta = with stdenv.lib; {
+    homepage = "http://www.ansible.com";
+    description = "A simple automation tool";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.xnaveira ];
+    platforms = platforms.linux ++ [ "x86_64-darwin" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c025469152b3..d2ef7b255860 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7322,6 +7322,7 @@ with pkgs;
 
   augeas = callPackage ../tools/system/augeas { };
 
+  ansible_1_9 = callPackage ../tools/admin/ansible/1.9.nix {};
   ansible_2_1 = callPackage ../tools/admin/ansible/2.1.nix {};
   ansible_2_2 = callPackage ../tools/admin/ansible/2.2.nix {};
   ansible_2_3 = callPackage ../tools/admin/ansible/2.3.nix {};
