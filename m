From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] mailman: remove unused derivation for mailman 2
Date: Fri, 17 Jan 2020 03:31:50 +0000
Message-ID: <77857.patch.150b9c4112c0@nixpkgs.nixlore.dev>
In-Reply-To: <77857@nixpkgs.nixlore.dev>
References: <77857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77857/commits/150b9c4112c01ea359c604a279c0641b95b4389f
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't referenced anywhere, so it's just dead code.
---
 pkgs/servers/mail/mailman/default.nix | 33 ---------------------------
 1 file changed, 33 deletions(-)
 delete mode 100644 pkgs/servers/mail/mailman/default.nix

diff --git a/pkgs/servers/mail/mailman/default.nix b/pkgs/servers/mail/mailman/default.nix
deleted file mode 100644
index e9f66b92be29..000000000000
--- a/pkgs/servers/mail/mailman/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{ stdenv, fetchurl, python2 }:
-
-stdenv.mkDerivation rec {
-  pname = "mailman";
-  version = "2.1.29";
-
-  src = fetchurl {
-    url = "mirror://gnu/mailman/${pname}-${version}.tgz";
-    sha256 = "0b0dpwf6ap260791c7lg2vpw30llf19hymbf2hja3s016rqp5243";
-  };
-
-  buildInputs = [ python2 python2.pkgs.dnspython ];
-
-  patches = [ ./fix-var-prefix.patch ];
-
-  configureFlags = [
-    "--without-permcheck"
-    "--with-cgi-ext=.cgi"
-    "--with-var-prefix=/var/lib/mailman"
-  ];
-
-  installTargets = "doinstall"; # Leave out the 'update' target that's implied by 'install'.
-
-  makeFlags = [ "DIRSETGID=:" ];
-
-  meta = {
-    homepage = https://www.gnu.org/software/mailman/;
-    description = "Free software for managing electronic mail discussion and e-newsletter lists";
-    license = stdenv.lib.licenses.gpl2Plus;
-    platforms = stdenv.lib.platforms.linux;
-    maintainers = [ stdenv.lib.maintainers.peti ];
-  };
-}
