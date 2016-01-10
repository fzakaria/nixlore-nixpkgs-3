From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] dovecot_pigeonhole: 0.4.3 -> 0.4.10
Date: Sun, 10 Jan 2016 04:57:00 +0000
Message-ID: <12290.patch.c956bc774b77@nixpkgs.nixlore.dev>
In-Reply-To: <12290@nixpkgs.nixlore.dev>
References: <12290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12290/commits/c956bc774b77d9e60ed50e6d28329f71afe5bc7b
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mail/dovecot-pigeonhole/default.nix       | 35 -----------------
 .../dovecot/plugins/pigeonhole/default.nix    | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 41 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/servers/mail/dovecot-pigeonhole/default.nix
 create mode 100644 pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix

diff --git a/pkgs/servers/mail/dovecot-pigeonhole/default.nix b/pkgs/servers/mail/dovecot-pigeonhole/default.nix
deleted file mode 100644
index 3ee73520d7ad..000000000000
--- a/pkgs/servers/mail/dovecot-pigeonhole/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{stdenv, fetchurl, dovecot22, openssl}:
-
-stdenv.mkDerivation rec {
-  name = "dovecot-pigeonhole-${version}";
-  version = "0.4.3";
-
-  src = fetchurl {
-    url = "http://pigeonhole.dovecot.org/releases/2.2/dovecot-2.2-pigeonhole-${version}.tar.gz";
-    sha256 = "0mypnkc980s3kd1bmy4f93dliwg6n8jfsac8r51jrpvv0ymz94nn";
-  };  
-
-  buildInputs = [ dovecot22 openssl ];
-
-  preConfigure = ''
-    substituteInPlace src/managesieve/managesieve-settings.c --replace \
-      ".executable = \"managesieve\"" \
-      ".executable = \"$out/libexec/dovecot/managesieve\""
-    substituteInPlace src/managesieve-login/managesieve-login-settings.c --replace \
-      ".executable = \"managesieve-login\"" \
-      ".executable = \"$out/libexec/dovecot/managesieve-login\""
-  ''; 
-
-  configureFlags = [ 
-    "--with-dovecot=${dovecot22}/lib/dovecot"
-    "--without-dovecot-install-dirs"
-    "--with-moduledir=$(out)/lib/dovecot"
-  ];  
-
-  meta = with stdenv.lib; {
-    homepage = http://pigeonhole.dovecot.org/;
-    description = "A sieve plugin for the Dovecot IMAP server";
-    license = licenses.lgpl21;
-    maintainers = [ maintainers.rickynils ];
-  };  
-}
diff --git a/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix b/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix
new file mode 100644
index 000000000000..385cf7d35ba8
--- /dev/null
+++ b/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix
@@ -0,0 +1,38 @@
+{ stdenv, fetchurl, dovecot, openssl }:
+
+stdenv.mkDerivation rec {
+  name = "dovecot-pigeonhole-${version}";
+  version = "0.4.10";
+
+  src = fetchurl {
+    url = "http://pigeonhole.dovecot.org/releases/2.2/dovecot-2.2-pigeonhole-${version}.tar.gz";
+    sha256 = "0vvjj1yjr189rn8f41z5rj8gfvk24a8j33q6spb6bd6k1wbfgpz9";
+  };
+
+  buildInputs = [ dovecot openssl ];
+
+  preConfigure = ''
+    substituteInPlace src/managesieve/managesieve-settings.c --replace \
+      ".executable = \"managesieve\"" \
+      ".executable = \"$out/libexec/dovecot/managesieve\""
+    substituteInPlace src/managesieve-login/managesieve-login-settings.c --replace \
+      ".executable = \"managesieve-login\"" \
+      ".executable = \"$out/libexec/dovecot/managesieve-login\""
+  '';
+
+  configureFlags = [
+    "--with-dovecot=${dovecot}/lib/dovecot"
+    "--without-dovecot-install-dirs"
+    "--with-moduledir=$(out)/lib/dovecot"
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    homepage = http://pigeonhole.dovecot.org/;
+    description = "A sieve plugin for the Dovecot IMAP server";
+    license = licenses.lgpl21;
+    maintainers = [ maintainers.rickynils ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f686ce754324..a4abd6a54a28 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9234,7 +9234,9 @@ let
 
   dovecot22 = callPackage ../servers/mail/dovecot/2.2.x.nix { };
 
-  dovecot_pigeonhole = callPackage ../servers/mail/dovecot-pigeonhole { };
+  dovecot_pigeonhole = callPackage ../servers/mail/dovecot/plugins/pigeonhole {
+    dovecot = dovecot22;
+  };
 
   dspam = callPackage ../servers/mail/dspam {
     inherit (perlPackages) NetSMTP;
