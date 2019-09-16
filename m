From: "Nick Spinale" <nick@nickspinale.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gnupg: fix cross-compilation
Date: Mon, 16 Sep 2019 10:54:19 +0000
Message-ID: <68889.patch.e39d627a122d@nixpkgs.nixlore.dev>
In-Reply-To: <68889@nixpkgs.nixlore.dev>
References: <68889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68889/commits/e39d627a122de18e9b133e8f4c0ed3e006cbde5d
X-GitHub-Login: nspin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg/22.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/gnupg/22.nix b/pkgs/tools/security/gnupg/22.nix
index 90bd55f55a23..e2f460e7e308 100644
--- a/pkgs/tools/security/gnupg/22.nix
+++ b/pkgs/tools/security/gnupg/22.nix
@@ -24,9 +24,9 @@ stdenv.mkDerivation rec {
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
-  nativeBuildInputs = [ pkgconfig ];
+  nativeBuildInputs = [ pkgconfig texinfo ];
   buildInputs = [
-    libgcrypt libassuan libksba libiconv npth gettext texinfo
+    libgcrypt libassuan libksba libiconv npth gettext
     readline libusb gnutls adns openldap zlib bzip2 sqlite
   ];
 
