From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] dkimproxy: init at 1.4.1
Date: Sat, 27 May 2017 09:17:33 +0000
Message-ID: <26147.patch.de09c65b3dc5@nixpkgs.nixlore.dev>
In-Reply-To: <26147@nixpkgs.nixlore.dev>
References: <26147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26147/commits/de09c65b3dc53345b43c300876ba2a0e082ebb58
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/dkimproxy/default.nix | 36 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  4 +++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/servers/mail/dkimproxy/default.nix

diff --git a/pkgs/servers/mail/dkimproxy/default.nix b/pkgs/servers/mail/dkimproxy/default.nix
new file mode 100644
index 000000000000..d9c4819cebad
--- /dev/null
+++ b/pkgs/servers/mail/dkimproxy/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, buildPerlPackage, fetchurl, Error, MailDKIM, MIMEtools, NetServer}:
+
+let
+  pkg = "dkimproxy";
+  version = "1.4.1";
+in
+buildPerlPackage rec {
+  name = "${pkg}-${version}";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/dkimproxy/${name}.tar.gz";
+    sha256 = "1gc5c7lg2qrlck7b0lvjfqr824ch6jkrzkpsn0gjvlzg7hfmld75";
+  };
+
+  propagatedBuildInputs = [ Error MailDKIM MIMEtools NetServer ];
+
+  # Disable all things adapted to library perl packages
+  doCheck = false;
+  outputs = [ "out" ];
+
+  # Use "normal" build setup
+  configurePhase = ''
+    ./configure --prefix=$out
+  '';
+  installPhase = ''
+    make install
+  '';
+
+  meta = {
+    description = "SMTP-proxy that signs and/or verifies emails";
+    homepage = http://dkimproxy.sourceforge.net/;
+    license = stdenv.lib.licenses.gpl2Plus;
+    maintainers = [ ];
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4655c98c2e1a..ce606c20d914 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10775,6 +10775,10 @@ with pkgs;
 
   diod = callPackage ../servers/diod { lua = lua5_1; };
 
+  dkimproxy = callPackage ../servers/mail/dkimproxy {
+    inherit (perlPackages) Error MailDKIM MIMEtools NetServer;
+  };
+
   dnschain = callPackage ../servers/dnschain { };
 
   dovecot = callPackage ../servers/mail/dovecot { };
