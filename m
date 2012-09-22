From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dovecot: drop obsolete versions 1.0.3 and 1.1.1
Date: Sat, 22 Sep 2012 09:53:53 +0000
Message-ID: <130.patch.ee99c63035d5@nixpkgs.nixlore.dev>
In-Reply-To: <130@nixpkgs.nixlore.dev>
References: <130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130/commits/ee99c63035d5e00dd2821d9e466e1e71e7105af9
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/dovecot/1.0.3.nix   | 16 ----------------
 pkgs/servers/mail/dovecot/1.1.1.nix   | 20 --------------------
 pkgs/servers/mail/dovecot/2.x.nix     | 27 ---------------------------
 pkgs/servers/mail/dovecot/default.nix | 27 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  5 +----
 5 files changed, 28 insertions(+), 67 deletions(-)
 delete mode 100644 pkgs/servers/mail/dovecot/1.0.3.nix
 delete mode 100644 pkgs/servers/mail/dovecot/1.1.1.nix
 delete mode 100644 pkgs/servers/mail/dovecot/2.x.nix
 create mode 100644 pkgs/servers/mail/dovecot/default.nix

diff --git a/pkgs/servers/mail/dovecot/1.0.3.nix b/pkgs/servers/mail/dovecot/1.0.3.nix
deleted file mode 100644
index 70e84fa51b03..000000000000
--- a/pkgs/servers/mail/dovecot/1.0.3.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{stdenv, fetchurl
-  , openssl
-  , pam
-}:
-
-stdenv.mkDerivation {
-  name = "dovecot-1.0.3";
-
-  buildInputs = [openssl pam];
-
-  src = fetchurl {
-    url = http://dovecot.org/releases/1.0/dovecot-1.0.3.tar.gz;
-    sha256 = "14b3sbvj9xpm5mjwfavwrcwmzfdgian51ncspl8j83cd8j01jdjz";
-  };
-  
-}
diff --git a/pkgs/servers/mail/dovecot/1.1.1.nix b/pkgs/servers/mail/dovecot/1.1.1.nix
deleted file mode 100644
index 103f79652fd8..000000000000
--- a/pkgs/servers/mail/dovecot/1.1.1.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{stdenv, fetchurl
-  , openssl
-  , pam
-}:
-
-let 
-  version = "1.1.1"; 
-in
-
-stdenv.mkDerivation {
-  name = "dovecot-${version}";
-
-  buildInputs = [openssl pam];
-
-  src = fetchurl {
-    url = "http://dovecot.org/releases/1.1/dovecot-${version}.tar.gz";
-    sha256 = "0plzrzz07k0cylk9323gs9fzlv176y6nd6am660b6dch4p884sck";
-  };
-  
-}
diff --git a/pkgs/servers/mail/dovecot/2.x.nix b/pkgs/servers/mail/dovecot/2.x.nix
deleted file mode 100644
index 1b4fbe7c7cc2..000000000000
--- a/pkgs/servers/mail/dovecot/2.x.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{stdenv, fetchurl, openssl, pam, bzip2, zlib, inotifyTools, openldap}:
-
-stdenv.mkDerivation rec {
-  name = "dovecot-2.1.8";
-
-  buildInputs = [openssl pam bzip2 zlib inotifyTools openldap];
-
-  src = fetchurl {
-    url = "http://dovecot.org/releases/2.1/${name}.tar.gz";
-    sha256 = "03801f4agcwdpqyg6dfxlga3750pnhk4gaf8m7sjq1qmz2277028";
-  };
-
-  # It will hardcode this for /var/lib/dovecot.
-  # http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=626211
-  configureFlags = [
-    "--localstatedir=/var"
-    "--with-ldap"
-  ];
-
-  meta = {
-    homepage = http://dovecot.org/;
-    description = "Open source IMAP and POP3 email server written with security primarily in mind";
-    maintainers = with stdenv.lib.maintainers; [viric];
-    platforms = with stdenv.lib.platforms; linux;
-  };
-  
-}
diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
new file mode 100644
index 000000000000..675e2ae7479d
--- /dev/null
+++ b/pkgs/servers/mail/dovecot/default.nix
@@ -0,0 +1,27 @@
+{stdenv, fetchurl, openssl, pam, bzip2, zlib, inotifyTools, openldap}:
+
+stdenv.mkDerivation rec {
+  name = "dovecot-2.1.8";
+
+  buildInputs = [openssl pam bzip2 zlib inotifyTools openldap];
+
+  src = fetchurl {
+    url = "http://dovecot.org/releases/2.1/${name}.tar.gz";
+    sha256 = "03801f4agcwdpqyg6dfxlga3750pnhk4gaf8m7sjq1qmz2277028";
+  };
+
+  # It will hardcode this for /var/lib/dovecot.
+  # http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=626211
+  configureFlags = [
+    "--localstatedir=/var"
+    "--with-ldap"
+  ];
+
+  meta = {
+    homepage = http://dovecot.org/;
+    description = "Open source IMAP and POP3 email server written with security primarily in mind";
+    maintainers = with stdenv.lib.maintainers; [viric simons];
+    platforms = with stdenv.lib.platforms; linux;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e2481ffd5a23..1dcd26a5d68e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5267,10 +5267,7 @@ let
     inherit stdenv lib dict;
   };
 
-  dovecot = callPackage ../servers/mail/dovecot/1.0.3.nix { };
-  dovecot_1_1_1 = callPackage ../servers/mail/dovecot/1.1.1.nix { };
-  dovecot_2 = callPackage ../servers/mail/dovecot/2.x.nix { };
-  dovecot_2_0 = pkgs.dovecot_2; # Actually, 2.1
+  dovecot = callPackage ../servers/mail/dovecot { };
 
   ejabberd = callPackage ../servers/xmpp/ejabberd { };
 
