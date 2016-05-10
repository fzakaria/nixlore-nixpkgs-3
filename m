From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] letsencrypt: rename to certbot (#15370 for discussion)
Date: Tue, 10 May 2016 20:06:38 +0000
Message-ID: <15370.patch.e0151a6747a6@nixpkgs.nixlore.dev>
In-Reply-To: <15370@nixpkgs.nixlore.dev>
References: <15370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15370/commits/e0151a6747a60b8eeddbf3b9f07b00331689161a
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/certbot/default.nix     | 51 ++++++++++++++++++++++++
 pkgs/tools/admin/letsencrypt/default.nix | 50 -----------------------
 pkgs/top-level/aliases.nix               |  1 +
 pkgs/top-level/all-packages.nix          |  2 +-
 4 files changed, 53 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/tools/admin/certbot/default.nix
 delete mode 100644 pkgs/tools/admin/letsencrypt/default.nix

diff --git a/pkgs/tools/admin/certbot/default.nix b/pkgs/tools/admin/certbot/default.nix
new file mode 100644
index 000000000000..095bf855825d
--- /dev/null
+++ b/pkgs/tools/admin/certbot/default.nix
@@ -0,0 +1,51 @@
+{ stdenv, pythonPackages, fetchFromGitHub, dialog }:
+
+pythonPackages.buildPythonApplication rec {
+  name = "certbot-${version}";
+  # when the renamed version is released update patchPhase
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "certbot";
+    repo = "certbot";
+    rev = "v${version}";
+    sha256 = "0x098cdyfgqvh7x5d3sz56qjpjyg5b4fl82086sm43d8mbz0h5rm";
+  };
+
+  propagatedBuildInputs = with pythonPackages; [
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
+  buildInputs = [ dialog ] ++ (with pythonPackages; [ nose mock gnureadline ]);
+
+  patchPhase = ''
+    substituteInPlace letsencrypt/notify.py --replace "/usr/sbin/sendmail" "/var/setuid-wrappers/sendmail"
+    substituteInPlace letsencrypt/le_util.py --replace "sw_vers" "/usr/bin/sw_vers"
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
+    maintainers = [ maintainers.iElectric ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/tools/admin/letsencrypt/default.nix b/pkgs/tools/admin/letsencrypt/default.nix
deleted file mode 100644
index ce5221e6d182..000000000000
--- a/pkgs/tools/admin/letsencrypt/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{ stdenv, pythonPackages, fetchFromGitHub, dialog }:
-
-pythonPackages.buildPythonApplication rec {
-  name = "letsencrypt-${version}";
-  version = "0.5.0";
-
-  src = fetchFromGitHub {
-    owner = "certbot";
-    repo = "certbot";
-    rev = "v${version}";
-    sha256 = "0x098cdyfgqvh7x5d3sz56qjpjyg5b4fl82086sm43d8mbz0h5rm";
-  };
-
-  propagatedBuildInputs = with pythonPackages; [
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
-  buildInputs = [ dialog ] ++ (with pythonPackages; [ nose mock gnureadline ]);
-
-  patchPhase = ''
-    substituteInPlace letsencrypt/notify.py --replace "/usr/sbin/sendmail" "/var/setuid-wrappers/sendmail"
-    substituteInPlace letsencrypt/le_util.py --replace "sw_vers" "/usr/bin/sw_vers"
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
-    maintainers = [ maintainers.iElectric ];
-    license = licenses.asl20;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 964e78413441..e78d8e5bda99 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -53,6 +53,7 @@ doNotDisplayTwice rec {
   inotifyTools = inotify-tools;
   joseki = apache-jena-fuseki; # added 2016-02-28
   jquery_ui = jquery-ui;  # added 2014-09-07
+  letsencrypt = certbot; # added 2016-05-10
   libdbusmenu_qt5 = qt5.libdbusmenu;  # added 2015-12-19
   libcap_manpages = libcap.doc; # added 2016-04-29
   libcap_pam = if stdenv.isLinux then libcap.pam else null; # added 2016-04-29
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index edb0e489a773..6022ec5ad08b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7411,7 +7411,7 @@ in
     libpng = libpng12;
   };
 
-  letsencrypt = callPackage ../tools/admin/letsencrypt { };
+  certbot = callPackage ../tools/admin/certbot { };
 
   lib3ds = callPackage ../development/libraries/lib3ds { };
 
