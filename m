From: "Travis Athougies" <iammisc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Cross-compilation changes
Date: Sat, 27 Oct 2018 06:21:15 +0000
Message-ID: <49218.patch.4177dc3f7745@nixpkgs.nixlore.dev>
In-Reply-To: <49218@nixpkgs.nixlore.dev>
References: <49218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49218/commits/4177dc3f774523fea7d181601d7c3301fda13790
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/networking.nix           |  6 +--
 nixos/modules/config/system-path.nix          |  4 +-
 .../system/activation/activation-script.nix   |  4 +-
 pkgs/os-specific/linux/musl-utils/default.nix | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 5 files changed, 52 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/os-specific/linux/musl-utils/default.nix

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index 1ef5313d3fdd..c4dab8c34e3f 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -199,9 +199,6 @@ in
         # /etc/protocols: IP protocol numbers.
         "protocols".source  = pkgs.iana-etc + "/etc/protocols";
 
-        # /etc/rpc: RPC program numbers.
-        "rpc".source = pkgs.glibc.out + "/etc/rpc";
-
         # /etc/hosts: Hostname-to-IP mappings.
         "hosts".text =
           let oneToString = set : ip : ip + " " + concatStringsSep " " ( getAttr ip set );
@@ -251,6 +248,9 @@ in
         "resolv.conf".source = "${pkgs.systemd}/lib/systemd/resolv.conf";
       } // optionalAttrs (config.services.resolved.enable && dnsmasqResolve) {
         "dnsmasq-resolv.conf".source = "/run/systemd/resolve/resolv.conf";
+      } // optionalAttrs (!pkgs.stdenv.hostPlatform.isMusl) {
+        # /etc/rpc: RPC program numbers.
+        "rpc".source = pkgs.glibc.out + "/etc/rpc";
       };
 
       networking.proxy.envVars =
diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
index c07e19bd03c4..aea6f1ad88ef 100644
--- a/nixos/modules/config/system-path.nix
+++ b/nixos/modules/config/system-path.nix
@@ -19,7 +19,9 @@ let
       pkgs.diffutils
       pkgs.findutils
       pkgs.gawk
-      pkgs.glibc # for ldd, getent
+      (if pkgs.stdenv.hostPlatform.isMusl
+       then pkgs.musl-utils
+       else pkgs.glibc) # for ldd, getent
       pkgs.gnugrep
       pkgs.gnupatch
       pkgs.gnused
diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index b1eaf0189562..9eaa70ff9fc2 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -21,7 +21,9 @@ let
     [ coreutils
       gnugrep
       findutils
-      glibc # needed for getent
+      (if pkgs.stdenv.hostPlatform.isMusl
+       then pkgs.musl-utils
+       else glibc) # needed for getent
       shadow
       nettools # needed for hostname
       utillinux # needed for mount and mountpoint
diff --git a/pkgs/os-specific/linux/musl-utils/default.nix b/pkgs/os-specific/linux/musl-utils/default.nix
new file mode 100644
index 000000000000..f2ce9b2e3df0
--- /dev/null
+++ b/pkgs/os-specific/linux/musl-utils/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, lib, musl, ... }:
+
+with lib;
+
+let
+  getent_c = builtins.fetchurl {
+    url = https://raw.githubusercontent.com/alpinelinux/aports/89a718d88ec7466e721f3bbe9ede5ffe58061d78/main/musl/getent.c;
+    sha256 = "0b4jqnsmv1hjgcz7db3vd61k682aphl59c3yhwya2q7mkc6g48xk";
+  };
+
+  getconf_c = builtins.fetchurl {
+    url = https://raw.githubusercontent.com/alpinelinux/aports/89a718d88ec7466e721f3bbe9ede5ffe58061d78/main/musl/getconf.c;
+    sha256 = "0z14ml5343p5gapxw9fnbn2r72r7v2gk8662iifjrblh6sxhqzfq";
+  };
+
+  iconv_c = builtins.fetchurl {
+    url = https://raw.githubusercontent.com/alpinelinux/aports/89a718d88ec7466e721f3bbe9ede5ffe58061d78/main/musl/iconv.c;
+    sha256 = "1mzxnc2ncq8lw9x6n7p00fvfklc9p3wfv28m68j0dfz5l8q2k6pp";
+  };
+
+in stdenv.mkDerivation rec {
+  name = "musl-utils-${version}";
+  version = "1.1.20";
+
+  buildInputs = [ musl ];
+
+  unpackPhase = "true";
+
+  buildPhase = ''
+     ${getBin stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc ${getent_c} -o getent
+     ${getBin stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc ${getconf_c} -o getconf
+     ${getBin stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc ${iconv_c} -o iconv
+  '';
+
+  installPhase = ''
+     mkdir -p $out/bin
+     cp getent $out/bin/getent
+     cp getconf $out/bin/getconf
+     cp iconv $out/bin/iconv
+     ln -s ${musl}/lib/libc.so $out/bin/ldd
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1fdeed352907..f1abec3b19ea 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14662,6 +14662,7 @@ with pkgs;
   multipath-tools = callPackage ../os-specific/linux/multipath-tools { };
 
   musl = callPackage ../os-specific/linux/musl { };
+  musl-utils = callPackage ../os-specific/linux/musl-utils { };
 
   nettools = if stdenv.isLinux then callPackage ../os-specific/linux/net-tools { }
              else unixtools.nettools;
