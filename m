From: "PkmX" <pkmx.tw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Add package 'libchewing'.
Date: Sun, 09 Feb 2014 04:38:50 +0000
Message-ID: <1713.patch.96cb98370ccb@nixpkgs.nixlore.dev>
In-Reply-To: <1713@nixpkgs.nixlore.dev>
References: <1713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1713/commits/96cb98370ccb318bc307920c952155aa557de3fc
X-GitHub-Login: PkmX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conflicts:
	pkgs/top-level/all-packages.nix
---
 pkgs/development/libraries/libchewing/default.nix | 14 ++++++++++++++
 pkgs/top-level/all-packages.nix                   |  2 ++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/development/libraries/libchewing/default.nix

diff --git a/pkgs/development/libraries/libchewing/default.nix b/pkgs/development/libraries/libchewing/default.nix
new file mode 100644
index 000000000000..a0caad0c2641
--- /dev/null
+++ b/pkgs/development/libraries/libchewing/default.nix
@@ -0,0 +1,14 @@
+{stdenv, fetchurl}:
+
+let
+  pkgname = "libchewing";
+  version = "0.3.5";
+
+in stdenv.mkDerivation {
+  name = "${pkgname}-${version}";
+
+  src = fetchurl {
+    url = "https://chewing.googlecode.com/files/${pkgname}-${version}.tar.bz2";
+    sha1 = "5ee3941f0f62fa14fbda53e1032970b04a7a88b7";
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a51d1d33f566..cde3cb9f5ef8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4625,6 +4625,8 @@ let
 
   libchamplain_0_6 = callPackage ../development/libraries/libchamplain/0.6.nix {};
 
+  libchewing = callPackage ../development/libraries/libchewing {};
+
   libchop = callPackage ../development/libraries/libchop {
     gnutls = gnutls31;
   };
