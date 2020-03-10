From: "caadar" <v88m@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups-pdf: init at 3.0.1
Date: Tue, 10 Mar 2020 18:45:51 +0000
Message-ID: <82270.patch.c1d52ea4c481@nixpkgs.nixlore.dev>
In-Reply-To: <82270@nixpkgs.nixlore.dev>
References: <82270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82270/commits/c1d52ea4c4818e994b646e1a2c5cbb26301d72e4
X-GitHub-Login: caadar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/printing/cups-pdf.nix | 81 ++++++++++++++++++++
 pkgs/misc/cups/drivers/cups-pdf/default.nix  | 64 ++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 3 files changed, 147 insertions(+)
 create mode 100644 nixos/modules/services/printing/cups-pdf.nix
 create mode 100644 pkgs/misc/cups/drivers/cups-pdf/default.nix

diff --git a/nixos/modules/services/printing/cups-pdf.nix b/nixos/modules/services/printing/cups-pdf.nix
new file mode 100644
index 000000000000..3dca7c4f35f2
--- /dev/null
+++ b/nixos/modules/services/printing/cups-pdf.nix
@@ -0,0 +1,81 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.services.printing.cups-pdf;
+
+  reminder = ''
+    ### Don't edit this file. Set the NixOS option
+    ### ‘services.printing.cups-pdf.configurations’
+    ###
+    ### Read docs and find default config in
+    ### ${pkgs.cups-pdf}/share/doc
+
+
+  '';
+
+in
+
+{
+
+  options = {
+
+    services.printing.cups-pdf = {
+
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Enable virtual PDF printer for CUPS.
+        '';
+      };
+
+      configurations = mkOption {
+        type = types.attrsOf types.str;
+        default = {};
+        description = ''
+          Configuration names and their associated definitions.
+        '';
+        example = literalExample ''
+          { cups-pdf = '''
+              Out ''${HOME}/printed
+            ''';
+             cups-pdf-PDF-debug = '''
+              LogType 7
+            ''';
+          }
+        '';
+      };
+
+    };
+
+  };
+
+  config = mkIf cfg.enable {
+
+    environment.systemPackages = with pkgs; [ cups-pdf ];
+    services.printing.drivers = with pkgs; [ cups-pdf ];
+
+    security.wrappers.cups-pdf = {
+      source = "${pkgs.cups-pdf}/lib/cups/backend.orig/cups-pdf";
+      owner = "root";
+      group = "root";
+      permissions = "u+rwx,g-rwx,o-rwx";
+    };
+
+    ###  From README file:
+    ###  ----------------
+    ###  To create multiple instances of the backend with different configurations, simply
+    ###  copy several config files in your config directory, naming them
+    ###  cups-pdf-<NAME>.conf, where <NAME> is a unique identifier for this instance.
+    ###  You can then select the new instances as URI when creating a new printer in CUPS.
+    environment.etc = mapAttrs' (name: value: {
+      name = "cups-pdf/${name}.conf";
+      value = { text = reminder + value; };
+    }) cfg.configurations;
+
+  };
+
+}
diff --git a/pkgs/misc/cups/drivers/cups-pdf/default.nix b/pkgs/misc/cups/drivers/cups-pdf/default.nix
new file mode 100644
index 000000000000..db39055a9378
--- /dev/null
+++ b/pkgs/misc/cups/drivers/cups-pdf/default.nix
@@ -0,0 +1,64 @@
+{ stdenv, fetchurl, cups, ghostscript }:
+
+stdenv.mkDerivation rec {
+  pname = "cups-pdf";
+  version = "3.0.1";
+
+  src = fetchurl {
+    url = "https://www.cups-pdf.de/src/${pname}_${version}.tar.gz";
+    sha256 = "0ccmm9crrm07nqzn4aikbys2bflkgzc044j1bvz6j53zzznnk1kk";
+  };
+
+  buildInputs = [ cups ghostscript ];
+
+  preBuild = ''
+    sed '/#define CP_CONFIG_PATH/s@/etc/cups@/etc/cups-pdf@' -i src/cups-pdf.h
+    substituteInPlace src/cups-pdf.h --replace "/usr/bin/gs" "${ghostscript}/bin/gs"
+    substituteInPlace extra/cups-pdf.conf --replace "/usr/bin/gs" "${ghostscript}/bin/gs"
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    pushd src >/dev/null
+    $CC -s ${pname}.c -o ${pname} -lcups
+    popd >/dev/null
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    # From README: CUPS-PDF requires root privileges since it has to
+    # modify file ownerships. In order to ensure CUPS-PDF is running
+    # with the required root privileges you have to make 'root' the
+    # owner of the cups-pdf backend and set the file permissions of
+    # the backend to 0700 (root only). So we use
+    # `security.wrappers.cups-pdf' and install provided backend as
+    # source for it:
+    install -D -t $out/lib/cups/backend.orig src/cups-pdf
+
+    # Install PPDs:
+    install -D -m0644 -t $out/share/cups/model/CUPS-PDF extra/*.ppd
+
+    # Install docs:
+    install -D -m0644 -t $out/share/doc {README,ChangeLog}
+    install -D -m0644 -t $out/share/doc extra/cups-pdf.conf
+
+    # Install the real backend:
+    mkdir -p $out/lib/cups/backend
+    ln -s /run/wrappers/bin/cups-pdf $out/lib/cups/backend/cups-pdf
+
+    runHook postInstall
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A virtual PDF printer for CUPS";
+    homepage = "https://www.cups-pdf.de";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ caadar ];
+    platforms = platforms.unix;
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 269cfe4fe0d6..a44b1510792d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24886,6 +24886,8 @@ in
 
   cups-filters = callPackage ../misc/cups/filters.nix { };
 
+  cups-pdf = callPackage ../misc/cups/drivers/cups-pdf { };
+
   cups-pk-helper = callPackage ../misc/cups/cups-pk-helper.nix { };
 
   cups-kyocera = callPackage ../misc/cups/drivers/kyocera {};
