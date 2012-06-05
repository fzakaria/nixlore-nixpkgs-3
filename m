From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add package for vlock from Debian mirror.
Date: Tue, 05 Jun 2012 14:22:25 +0000
Message-ID: <6.patch.d4d95fca126c@nixpkgs.nixlore.dev>
In-Reply-To: <6@nixpkgs.nixlore.dev>
References: <6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6/commits/d4d95fca126cf4fc11568829714927ef23522ed9
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is mainly because the original upstream URL is not available anymore.
---
 pkgs/misc/screensavers/vlock/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/misc/screensavers/vlock/default.nix

diff --git a/pkgs/misc/screensavers/vlock/default.nix b/pkgs/misc/screensavers/vlock/default.nix
new file mode 100644
index 000000000000..f2cea3f257be
--- /dev/null
+++ b/pkgs/misc/screensavers/vlock/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchurl, pam }:
+
+stdenv.mkDerivation {
+  name = "vlock-2.2.2";
+  src = fetchurl
+  {
+    url = mirror://debian/pool/main/v/vlock/vlock_2.2.2.orig.tar.gz;
+    sha256 = "1b9gv7hmlb8swda5bn40lp1yki8b8wv29vdnhcjqfl6ir98551za";
+  };
+
+  prePatch = ''
+    sed -i -e '/INSTALL/s/-[og] [^ ]*//g' Makefile modules/Makefile
+  '';
+
+  configureFlags = "VLOCK_GROUP=root ROOT_GROUP=root";
+
+  buildInputs = [ pam ];
+
+  meta = {
+    description = "Virtual console locking program";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b89c56e841d..ce927e0d0b70 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4743,6 +4743,8 @@ let
     inherit (pkgs.pythonPackages) numpy;
   };
 
+  vlock = callPackage ../misc/screensavers/vlock { };
+
   vmime = callPackage ../development/libraries/vmime { };
 
   vrpn = callPackage ../development/libraries/vrpn { };
