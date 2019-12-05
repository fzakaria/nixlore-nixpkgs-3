From: "dawidsowa" <dawid_sowa@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam_gnupg: init at unstable-2019-10-25
Date: Thu, 05 Dec 2019 21:31:03 +0000
Message-ID: <75064.patch.4c510b2a9f5b@nixpkgs.nixlore.dev>
In-Reply-To: <75064@nixpkgs.nixlore.dev>
References: <75064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75064/commits/4c510b2a9f5b36f56756de5ed0d87f1c95fe4efc
X-GitHub-Login: dawidsowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/pam_gnupg/default.nix | 46 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/os-specific/linux/pam_gnupg/default.nix

diff --git a/pkgs/os-specific/linux/pam_gnupg/default.nix b/pkgs/os-specific/linux/pam_gnupg/default.nix
new file mode 100644
index 000000000000..d5b393be82ca
--- /dev/null
+++ b/pkgs/os-specific/linux/pam_gnupg/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, pkgconfig
+, gnupg
+, autoconf
+, automake
+, libtool
+, pam
+, libHX
+, libxml2
+, pcre
+, perl
+, openssl
+, cryptsetup}:
+
+stdenv.mkDerivation rec {
+  pname = "pam_gnupg";
+  version = "unstable-2019-10-25";
+
+  src = fetchFromGitHub {
+    owner = "cruegge";
+    repo = "pam-gnupg";
+    rev = "363a50820fc00d6af6f6c01b87bacab51b67cda7";
+    sha256 = "1qf3vsb7na49cgsvr03an5s7bnhj88c2g391rsd53qaxji2ni9mg";
+  };
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  buildInputs = [ gnupg autoconf automake libtool pam libHX libxml2 pcre perl openssl cryptsetup ];
+
+  preConfigure = ''
+    ./autogen.sh --prefix=$out
+    ./configure
+    '';
+
+  makeFlags = "DESTDIR=$(out)";
+
+  meta = with lib; {
+    description = "Unlock GnuPG keys on login";
+    homepage = "https://github.com/cruegge/pam-gnupg";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ dawidsowa ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8143360e49be..417a1a6a8cfb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16739,6 +16739,8 @@ in
   # pam_bioapi ( see http://www.thinkwiki.org/wiki/How_to_enable_the_fingerprint_reader )
 
   pam_ccreds = callPackage ../os-specific/linux/pam_ccreds { };
+  
+  pam_gnupg = callPackage ../os-specific/linux/pam_gnupg { };
 
   pam_krb5 = callPackage ../os-specific/linux/pam_krb5 { };
 
