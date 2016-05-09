From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] Add powerdns package.
Date: Mon, 09 May 2016 09:37:10 +0000
Message-ID: <15317.patch.ff7c9c0ccadc@nixpkgs.nixlore.dev>
In-Reply-To: <15317@nixpkgs.nixlore.dev>
References: <15317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15317/commits/ff7c9c0ccadcd2ec5b6ed30d370adf11b82d091d
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/flyingcircus/packages/default.nix |  2 ++
 .../flyingcircus/packages/powerdns.nix        | 26 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 nixos/modules/flyingcircus/packages/powerdns.nix

diff --git a/nixos/modules/flyingcircus/packages/default.nix b/nixos/modules/flyingcircus/packages/default.nix
index c2f5126f5f0d..b11f6cc280a5 100644
--- a/nixos/modules/flyingcircus/packages/default.nix
+++ b/nixos/modules/flyingcircus/packages/default.nix
@@ -8,6 +8,8 @@
     nagiosplugin = pkgs.callPackage ./nagiosplugin.nix { };
     fc-udev = pkgs.callPackage ./fc-udev { };
 
+    powerdns = pkgs.callPackage ./powerdns.nix { };
+
     percona = pkgs.callPackage ./percona.nix { boost = boost159; };
     qemu = pkgs.callPackage ./qemu-2.5.nix {
       inherit (pkgs.darwin.apple_sdk.frameworks) CoreServices Cocoa;
diff --git a/nixos/modules/flyingcircus/packages/powerdns.nix b/nixos/modules/flyingcircus/packages/powerdns.nix
new file mode 100644
index 000000000000..f9842cec4785
--- /dev/null
+++ b/nixos/modules/flyingcircus/packages/powerdns.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, pkgs, ... }:
+
+stdenv.mkDerivation rec {
+  name = "powerdns-${version}";
+  version = "3.4.8";
+
+  src = fetchurl {
+    url = "https://downloads.powerdns.com/releases/pdns-${version}.tar.bz2";
+    sha256 = "4f818fd09bff89625b4317cc7c05445f6e7bd9ea8d21e7eefeaaca07b8b0cd9f";
+  };
+
+  buildInputs = [
+     pkgs.boost
+     pkgs.openssl
+     pkgs.postgresql
+     ];
+
+  enableParallelBuilding = true;
+  configureFlagsArray = [
+    "--with-modules=bind random gpgsql"
+    ];
+  meta = {
+    homepage = https://www.powerdns.com/;
+    description = "The PowerDNS Authoritative Server is the only solution that enables authoritative DNS service from all major databases, including but not limited to MySQL, PostgreSQL, SQLite3, Oracle, Sybase, Microsoft SQL Server, LDAP and plain text files.";
+  };
+}
