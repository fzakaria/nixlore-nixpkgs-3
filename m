From: "Damien Cassou" <damien.cassou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update msmtp to 1.6.1
Date: Fri, 09 Jan 2015 16:31:55 +0000
Message-ID: <5669.patch.d4def5a07341@nixpkgs.nixlore.dev>
In-Reply-To: <5669@nixpkgs.nixlore.dev>
References: <5669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5669/commits/d4def5a07341075d55e158cd4797ea141632fe25
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/msmtp/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/msmtp/default.nix b/pkgs/applications/networking/msmtp/default.nix
index 2b42a275d8c7..86ad4031622f 100644
--- a/pkgs/applications/networking/msmtp/default.nix
+++ b/pkgs/applications/networking/msmtp/default.nix
@@ -1,15 +1,21 @@
 { stdenv, fetchurl, openssl, pkgconfig, gnutls, gsasl, libidn }:
 
 stdenv.mkDerivation rec {
-  name = "msmtp-1.4.32";
+  version = "1.6.1";
+  name = "msmtp-${version}";
 
   src = fetchurl {
-    url = "mirror://sourceforge/msmtp/${name}.tar.bz2";
-    sha256 = "122z38pv4q03w3mbnhrhg4w85a51258sfdg2ips0b6cgwz3wbw1b";
+    url = "mirror://sourceforge/msmtp/${name}.tar.xz";
+    sha256 = "1ws6hdpm8vfq4vwxjwgd8xndx5ax1ppnmxn0fhzlwj3pvkr4fpf4";
   };
 
   buildInputs = [ openssl pkgconfig gnutls gsasl libidn ];
 
+  postInstall = ''
+    cp scripts/msmtpq/msmtp-queue scripts/msmtpq/msmtpq $prefix/bin/
+    chmod +x $prefix/bin/msmtp-queue $prefix/bin/msmtpq
+  '';
+
   meta = {
       description = "Simple and easy to use SMTP client with excellent sendmail compatibility";
       homepage = "http://msmtp.sourceforge.net/";
