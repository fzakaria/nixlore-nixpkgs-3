From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netplan: init at 0.98+git20191004
Date: Sun, 24 Nov 2019 18:21:35 +0000
Message-ID: <74062.patch.85aed26ad315@nixpkgs.nixlore.dev>
In-Reply-To: <74062@nixpkgs.nixlore.dev>
References: <74062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74062/commits/85aed26ad31557f4cfd8687765f3c43cd2da9fb3
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest stable release didn't build due to errors in their Makefile.
Going for the at this time current master branch instead. The packages
needs a bunch of cleaning up in order to be portable. CUrrently that is
done during the postPatch phase but I intend to file upstream PRs to fix
those.
---
 pkgs/tools/networking/netplan/default.nix | 63 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/tools/networking/netplan/default.nix

diff --git a/pkgs/tools/networking/netplan/default.nix b/pkgs/tools/networking/netplan/default.nix
new file mode 100644
index 000000000000..7bbb3367cdba
--- /dev/null
+++ b/pkgs/tools/networking/netplan/default.nix
@@ -0,0 +1,63 @@
+{ stdenv
+, fetchFromGitHub
+, glib
+, libuuid
+, libyaml
+, pandoc
+, pkgconfig
+, python3
+, systemd
+, makeWrapper
+}:
+stdenv.mkDerivation rec {
+  pname = "netplan";
+  version = "0.98+git20191004";
+
+  src = fetchFromGitHub {
+    owner = "CanonicalLtd";
+    repo = "netplan";
+    rev = "a5397e60df489dcbbb476e610b08e01ed6aaecbf";
+    sha256 = "0hi1n6zxcm02a5zn47kk02km4p892fb9q5ycsgfhcvf32i6p3jji";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    pandoc
+    pkgconfig
+  ];
+  buildInputs = [
+    glib
+    libuuid
+    libyaml
+    systemd
+  ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "ROOTPREFIX=${placeholder "out"}"
+    "SYSTEMD_GENERATOR_DIR=${placeholder "out"}/lib/systemd/system-generators/"
+    "SYSTEMD_UNIT_DIR=${placeholder "out"}/lib/systemd/units/"
+    "BASH_COMPLETIONS_DIR=${placeholder "out"}/share/bash-completion/completions"
+  ];
+
+  postPatch = ''
+    sed -e 's,SYSTEMD_GENERATOR_DIR=,SYSTEMD_GENERATOR_DIR ?= ,' \
+        -e 's,SYSTEMD_UNIT_DIR=,SYSTEMD_UNIT_DIR ?= ,' \
+        -e 's,BASH_COMPLETIONS_DIR=,BASH_COMPLETIONS_DIR ?= ,' \
+        -i Makefile
+  '';
+
+  postFixup = let
+    pythonEnv = python3.withPackages (p: with p; [ pyyaml netifaces ]);
+  in ''
+    wrapProgram $out/bin/netplan \
+      --set PYTHONPATH "${pythonEnv}/${python3.sitePackages}"
+  '';
+
+  meta = with stdenv.lib; {
+    license = licenses.gpl3;
+    homepage = "http://netplan.io";
+    description = "Backend-agnostic network configuration in YAML";
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 020e71e63d1a..2e739b07be9d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4152,6 +4152,8 @@ in
 
   netmask = callPackage ../tools/networking/netmask {};
 
+  netplan = callPackage ../tools/networking/netplan {};
+
   ipv6calc = callPackage ../tools/networking/ipv6calc {};
 
   ipxe = callPackage ../tools/misc/ipxe { };
