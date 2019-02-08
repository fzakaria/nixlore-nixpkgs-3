From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/php: init new php module for command line usage
Date: Fri, 08 Feb 2019 21:39:04 +0000
Message-ID: <55460.patch.8c52fd268870@nixpkgs.nixlore.dev>
In-Reply-To: <55460@nixpkgs.nixlore.dev>
References: <55460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55460/commits/8c52fd2688704c3bb80c4f8861b8f624d334ee0b
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix  |  1 +
 nixos/modules/programs/php.nix | 70 ++++++++++++++++++++++++++++++++++
 2 files changed, 71 insertions(+)
 create mode 100644 nixos/modules/programs/php.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 04bcb41cd07a..92c721866a34 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -113,6 +113,7 @@
   ./programs/nm-applet.nix
   ./programs/npm.nix
   ./programs/oblogout.nix
+  ./programs/php.nix
   ./programs/plotinus.nix
   ./programs/qt5ct.nix
   ./programs/screen.nix
diff --git a/nixos/modules/programs/php.nix b/nixos/modules/programs/php.nix
new file mode 100644
index 000000000000..0099ec8c297c
--- /dev/null
+++ b/nixos/modules/programs/php.nix
@@ -0,0 +1,70 @@
+{ config, pkgs, lib, ... }:
+
+let
+
+  cfg = config.programs.php;
+
+  phpIni = pkgs.runCommand "php.ini" {
+    inherit (cfg) phpPackage phpOptions;
+    nixDefaults =
+      ''
+        ; Needed for PHP's mail() function.
+        sendmail_path = sendmail -t -i
+      '' + lib.optionalString (!isNull config.time.timeZone) ''
+        ; Apparently PHP doesn't use $TZ.
+        date.timezone = "${config.time.timeZone}"
+      '';
+    passAsFile = [ "nixDefaults" "phpOptions" ];
+  } ''
+    cat $phpPackage/etc/php.ini $nixDefaultsPath $phpOptionsPath > $out
+  '';
+
+  phpWrapper = pkgs.symlinkJoin {
+    name = "php";
+    paths = [ cfg.phpPackage ];
+    buildInputs = [ pkgs.makeWrapper ];
+    postBuild = ''
+      wrapProgram $out/bin/php --set PHPRC ${phpIni}
+    '';
+  };
+
+in
+{
+
+  # interface
+
+  options = {
+
+    programs.php = {
+
+      enable = lib.mkEnableOption "Enable PHP for the command line.";
+
+      phpPackage = lib.mkOption {
+        type = lib.types.package;
+        default = pkgs.php;
+        defaultText = "pkgs.php";
+        description = "Overridable attribute of the PHP package to use.";
+      };
+
+      phpOptions = lib.mkOption {
+        type = lib.types.lines;
+        default = "";
+        example = ''
+          date.timezone = "CET";
+        '';
+        description = "Options appended to the PHP configuration file <filename>php.ini</filename>.";
+      };
+
+    };
+
+  };
+
+  # implementation
+
+  config = lib.mkIf cfg.enable {
+
+    environment.systemPackages = [ phpWrapper ];
+
+  };
+
+}
