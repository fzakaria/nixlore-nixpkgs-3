From: "dev.hell" <devhell@mailfresser.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] profanity: Add profanity, a ncurses XMPP client
Date: Sun, 04 Jan 2015 21:41:49 +0000
Message-ID: <5582.patch.19aa2b5b0f5f@nixpkgs.nixlore.dev>
In-Reply-To: <5582@nixpkgs.nixlore.dev>
References: <5582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5582/commits/19aa2b5b0f5f18d67919485a9fa0ae45ad9efdad
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds profanity, a ncurses irssi-style XMPP client, which depends on
libstrophe.
---
 .../instant-messengers/profanity/default.nix  | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/profanity/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/profanity/default.nix b/pkgs/applications/networking/instant-messengers/profanity/default.nix
new file mode 100644
index 000000000000..8f28c572b000
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/profanity/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, automake, autoconf, pkgconfig, glib, openssl, expat, ncurses, libnotify, libotr, curl, libstrophe }:
+
+stdenv.mkDerivation rec {
+  name = "profanity-${version}";
+  version = "0.4.5";
+
+  src = fetchurl {
+    url = "http://www.profanity.im/profanity-${version}.tar.gz";
+    sha256 = "0qzwqxcxf695z3gf94psd2x619vlp4hkkjmkrpsla1ns0f6v6dkl";
+  };
+
+  buildInputs = [ automake autoconf pkgconfig glib openssl expat ncurses libnotify libotr curl libstrophe ];
+
+  preConfigure = "sh bootstrap.sh";
+
+  meta = {
+    description = "A console based XMPP client";
+    longDescription = ''
+      Profanity is a console based XMPP client written in C using ncurses and
+      libstrophe, inspired by Irssi.
+    '';
+    homepage = http://profanity.im/;
+    license = stdenv.lib.licenses.gpl3Plus;
+    maintainers = [ stdenv.lib.maintainers.devhell ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 14a7fb0fd493..80abefbc1020 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10579,6 +10579,8 @@ let
   # And I don't want to rewrite all rules
   procmail = callPackage ../applications/misc/procmail { };
 
+  profanity = callPackage ../applications/networking/instant-messengers/profanity { };
+
   pstree = callPackage ../applications/misc/pstree { };
 
   pulseview = callPackage ../applications/science/electronics/pulseview { };
