From: =?utf-8?q?Milan_P=C3=A4ssler?= <me@pbb.lc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyrus_imapd: init at 3.0.12
Date: Thu, 11 Jul 2019 08:44:09 +0000
Message-ID: <64616.patch.210d31b123c2@nixpkgs.nixlore.dev>
In-Reply-To: <64616@nixpkgs.nixlore.dev>
References: <64616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64616/commits/210d31b123c242575ec65fd3c5264382605579e4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/cyrus-imapd/default.nix | 31 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/servers/mail/cyrus-imapd/default.nix

diff --git a/pkgs/servers/mail/cyrus-imapd/default.nix b/pkgs/servers/mail/cyrus-imapd/default.nix
new file mode 100644
index 000000000000..d6c969f5fd14
--- /dev/null
+++ b/pkgs/servers/mail/cyrus-imapd/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchurl, pkgconfig, perl, perlPackages, bison, flex, openssl, jansson, cyrus_sasl, icu, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  pname = "cyrus-imapd";
+  version = "3.0.12";
+
+  src = fetchurl {
+    url = "https://www.cyrusimap.org/releases/${pname}-${version}.tar.gz";
+    sha256 = "1lqb5y662fyad7hw1184ldwhz89cdl9d6bjrpjvdhvziy5i6866l";
+  };
+
+  nativeBuildInputs = [ pkgconfig flex bison perl makeWrapper ];
+  buildInputs = [ openssl jansson cyrus_sasl icu ];
+
+  postFixup = ''
+    for prog in installsieve sieveshell cyradm
+    do
+      wrapProgram $out/bin/$prog \
+          --set PATH ${stdenv.lib.makeBinPath [ perl ]} \
+          --set PERL5LIB "$PERL5LIB:$out/${perl.libPrefix}"
+    done
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://www.cyrusimap.org/imap/";
+    description = "An email, contacts and calendar server";
+    license = licenses.bsdOriginal;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ petabyteboy ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a53ae00ae6ee..ab3213339ba1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15002,6 +15002,8 @@ in
 
   couchpotato = callPackage ../servers/couchpotato {};
 
+  cyrus_imapd = callPackage ../servers/mail/cyrus-imapd { };
+
   dex-oidc = callPackage ../servers/dex { };
 
   doh-proxy = callPackage ../servers/dns/doh-proxy {
