From: "Pradeep Chhetri" <pradeep.chhetri89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Maintaining two versions of certbot
Date: Sat, 28 Jan 2017 20:40:56 +0000
Message-ID: <22239.patch.a75850bedda0@nixpkgs.nixlore.dev>
In-Reply-To: <22239@nixpkgs.nixlore.dev>
References: <22239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22239/commits/a75850bedda04882df827eef9764021560abc3be
X-GitHub-Login: pradeepchhetri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/certbot/0.10.nix    | 52 ++++++++++++++++++++++++++++
 pkgs/tools/admin/certbot/0.9.nix     | 52 ++++++++++++++++++++++++++++
 pkgs/tools/admin/certbot/default.nix | 52 ----------------------------
 pkgs/tools/admin/simp_le/default.nix |  8 ++---
 pkgs/top-level/all-packages.nix      |  4 ++-
 pkgs/top-level/python-packages.nix   | 20 +++++++++--
 6 files changed, 129 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/tools/admin/certbot/0.10.nix
 create mode 100644 pkgs/tools/admin/certbot/0.9.nix
 delete mode 100644 pkgs/tools/admin/certbot/default.nix

diff --git a/pkgs/tools/admin/certbot/0.10.nix b/pkgs/tools/admin/certbot/0.10.nix
new file mode 100644
index 000000000000..c0bce5fc57bf
--- /dev/null
+++ b/pkgs/tools/admin/certbot/0.10.nix
@@ -0,0 +1,52 @@
+{ stdenv, python2Packages, fetchFromGitHub, dialog }:
+
+# Latest version of certbot supports python3 and python3 version of pythondialog
+
+python2Packages.buildPythonApplication rec {
+  name = "certbot-${version}";
+  version = "0.10.2";
+
+  src = fetchFromGitHub {
+    owner = "certbot";
+    repo = "certbot";
+    rev = "v${version}";
+    sha256 = "0j3i6381nb7x6vysi12swvry31bpzj8lg7ikkb5c50bciwbyvwxp";
+  };
+
+  propagatedBuildInputs = with python2Packages; [
+    ConfigArgParse
+    acme
+    configobj
+    cryptography
+    parsedatetime
+    psutil
+    pyRFC3339
+    pyopenssl
+    python2-pythondialog
+    pytz
+    six
+    zope_component
+    zope_interface
+  ];
+  buildInputs = [ dialog ] ++ (with python2Packages; [ nose mock gnureadline ]);
+
+  patchPhase = ''
+    substituteInPlace certbot/notify.py --replace "/usr/sbin/sendmail" "/var/setuid-wrappers/sendmail"
+    substituteInPlace certbot/util.py --replace "sw_vers" "/usr/bin/sw_vers"
+  '';
+
+  postInstall = ''
+    for i in $out/bin/*; do
+      wrapProgram "$i" --prefix PYTHONPATH : "$PYTHONPATH" \
+                       --prefix PATH : "${dialog}/bin:$PATH"
+    done
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = src.meta.homepage;
+    description = "ACME client that can obtain certs and extensibly update server configurations";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ domenkozar pradeepchhetri ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/tools/admin/certbot/0.9.nix b/pkgs/tools/admin/certbot/0.9.nix
new file mode 100644
index 000000000000..8ff147faacc4
--- /dev/null
+++ b/pkgs/tools/admin/certbot/0.9.nix
@@ -0,0 +1,52 @@
+{ stdenv, python2Packages, fetchFromGitHub, dialog }:
+
+# Latest version of certbot supports python3 and python3 version of pythondialog
+
+python2Packages.buildPythonApplication rec {
+  name = "certbot-${version}";
+  version = "0.9.3";
+
+  src = fetchFromGitHub {
+    owner = "certbot";
+    repo = "certbot";
+    rev = "v${version}";
+    sha256 = "03yfr8vlq62l0h14qk03flrkbvbv9mc5cf6rmh37naj8jwpl8cic";
+  };
+
+  propagatedBuildInputs = with python2Packages; [
+    ConfigArgParse
+    acme
+    configobj
+    cryptography
+    parsedatetime
+    psutil
+    pyRFC3339
+    pyopenssl
+    python2-pythondialog
+    pytz
+    six
+    zope_component
+    zope_interface
+  ];
+  buildInputs = [ dialog ] ++ (with python2Packages; [ nose mock gnureadline ]);
+
+  patchPhase = ''
+    substituteInPlace certbot/notify.py --replace "/usr/sbin/sendmail" "/var/setuid-wrappers/sendmail"
+    substituteInPlace certbot/util.py --replace "sw_vers" "/usr/bin/sw_vers"
+  '';
+
+  postInstall = ''
+    for i in $out/bin/*; do
+      wrapProgram "$i" --prefix PYTHONPATH : "$PYTHONPATH" \
+                       --prefix PATH : "${dialog}/bin:$PATH"
+    done
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = src.meta.homepage;
+    description = "ACME client that can obtain certs and extensibly update server configurations";
+    platforms = platforms.unix;
+    maintainers = [ maintainers.domenkozar ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/tools/admin/certbot/default.nix b/pkgs/tools/admin/certbot/default.nix
deleted file mode 100644
index c0bce5fc57bf..000000000000
--- a/pkgs/tools/admin/certbot/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ stdenv, python2Packages, fetchFromGitHub, dialog }:
-
-# Latest version of certbot supports python3 and python3 version of pythondialog
-
-python2Packages.buildPythonApplication rec {
-  name = "certbot-${version}";
-  version = "0.10.2";
-
-  src = fetchFromGitHub {
-    owner = "certbot";
-    repo = "certbot";
-    rev = "v${version}";
-    sha256 = "0j3i6381nb7x6vysi12swvry31bpzj8lg7ikkb5c50bciwbyvwxp";
-  };
-
-  propagatedBuildInputs = with python2Packages; [
-    ConfigArgParse
-    acme
-    configobj
-    cryptography
-    parsedatetime
-    psutil
-    pyRFC3339
-    pyopenssl
-    python2-pythondialog
-    pytz
-    six
-    zope_component
-    zope_interface
-  ];
-  buildInputs = [ dialog ] ++ (with python2Packages; [ nose mock gnureadline ]);
-
-  patchPhase = ''
-    substituteInPlace certbot/notify.py --replace "/usr/sbin/sendmail" "/var/setuid-wrappers/sendmail"
-    substituteInPlace certbot/util.py --replace "sw_vers" "/usr/bin/sw_vers"
-  '';
-
-  postInstall = ''
-    for i in $out/bin/*; do
-      wrapProgram "$i" --prefix PYTHONPATH : "$PYTHONPATH" \
-                       --prefix PATH : "${dialog}/bin:$PATH"
-    done
-  '';
-
-  meta = with stdenv.lib; {
-    homepage = src.meta.homepage;
-    description = "ACME client that can obtain certs and extensibly update server configurations";
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ domenkozar pradeepchhetri ];
-    license = licenses.asl20;
-  };
-}
diff --git a/pkgs/tools/admin/simp_le/default.nix b/pkgs/tools/admin/simp_le/default.nix
index aef077e21a06..ec23865ca216 100644
--- a/pkgs/tools/admin/simp_le/default.nix
+++ b/pkgs/tools/admin/simp_le/default.nix
@@ -1,14 +1,14 @@
 { stdenv, fetchFromGitHub, fetchpatch, pythonPackages }:
 
 pythonPackages.buildPythonApplication rec {
-  name = "simp_le-2016-12-16";
+  name = "simp_le-2017-01-30";
 
   # kuba/simp_le seems unmaintained
   src = fetchFromGitHub {
     owner = "zenhack";
     repo = "simp_le";
-    rev = "63a43b8547cd9fbc87db6bcd9497c6e37f73abef";
-    sha256 = "04dr8lvcpi797722lsy06nxhlihrxdqgdy187pg3hl1ki2iq3ixx";
+    rev = "95b36cd5333651d767e681e9b5d9acf869da87cf";
+    sha256 = "0593v00ycbpldqw0zn7jigb5fk9hwh1s3r7kwlzafd5hhr9924y1";
   };
 
   propagatedBuildInputs = with pythonPackages; [ acme ];
@@ -17,7 +17,7 @@ pythonPackages.buildPythonApplication rec {
     inherit (src.meta) homepage;
     description = "Simple Let's Encrypt client";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ gebner nckx ];
+    maintainers = with maintainers; [ gebner nckx pradeepchhetri ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3d786bac286..0233d6497f97 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6923,7 +6923,9 @@ with pkgs;
 
   cegui = callPackage ../development/libraries/cegui {};
 
-  certbot = callPackage ../tools/admin/certbot { };
+  certbot_0_9 = callPackage ../tools/admin/certbot/0.9.nix {};
+  certbot_0_10 = callPackage ../tools/admin/certbot/0.10.nix {};
+  certbot = certbot_0_9;
 
   cgal = callPackage ../development/libraries/CGAL {};
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed96bdbf6715..02a8e1c2f958 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -419,8 +419,24 @@ in {
     };
   };
 
-  acme = buildPythonPackage rec {
-    inherit (pkgs.certbot) src version;
+  acme = self.acme_0_9;
+
+  acme_0_9 = buildPythonPackage rec {
+    inherit (pkgs.certbot_0_9) src version;
+
+    name = "acme-${version}";
+
+    propagatedBuildInputs = with self; [
+      cryptography pyasn1 pyopenssl pyRFC3339 pytz requests2 six werkzeug mock
+      ndg-httpsclient
+    ];
+
+    buildInputs = with self; [ nose ];
+    postUnpack = "sourceRoot=\${sourceRoot}/acme";
+  };
+
+  acme_0_10 = buildPythonPackage rec {
+    inherit (pkgs.certbot_0_10) src version;
 
     name = "acme-${version}";
 
