From: "pajowu" <git@ca.pajowu.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] browserpass: init at 1.0.2
Date: Mon, 10 Apr 2017 18:10:49 +0000
Message-ID: <24803.patch.857a3b872c43@nixpkgs.nixlore.dev>
In-Reply-To: <24803@nixpkgs.nixlore.dev>
References: <24803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24803/commits/857a3b872c430fd9a2fb09a07146ad0a9af36e07
X-GitHub-Login: pajowu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix               |  1 +
 nixos/modules/programs/browserpass.nix      | 26 +++++++++++++++
 pkgs/tools/security/browserpass/default.nix | 35 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 4 files changed, 64 insertions(+)
 create mode 100644 nixos/modules/programs/browserpass.nix
 create mode 100644 pkgs/tools/security/browserpass/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f7608a57d714..75b96bbd4141 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -71,6 +71,7 @@
   ./programs/atop.nix
   ./programs/bash/bash.nix
   ./programs/blcr.nix
+  ./programs/browserpass.nix
   ./programs/cdemu.nix
   ./programs/chromium.nix
   ./programs/command-not-found/command-not-found.nix
diff --git a/nixos/modules/programs/browserpass.nix b/nixos/modules/programs/browserpass.nix
new file mode 100644
index 000000000000..f550334c84cc
--- /dev/null
+++ b/nixos/modules/programs/browserpass.nix
@@ -0,0 +1,26 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+{
+
+  ###### interface
+  options = {
+    programs.browserpass = {
+      enable = mkOption {
+        default = false;
+        type = types.bool;
+        description = ''
+          Wheter to install the NativeMessaging configuration for installed browsers.
+        '';
+      };
+    };
+  };
+
+  ###### implementation
+  config = mkIf config.programs.browserpass.enable {
+    environment.systemPackages = [ pkgs.browserpass ];
+    environment.etc."chromium/native-messaging-hosts/com.dannyvankooten.browserpass.json".source = "${pkgs.browserpass}/etc/chrome-host.json";
+    environment.etc."opt/chrome/native-messaging-hosts/com.dannyvankooten.browserpass.json".source = "${pkgs.browserpass}/etc/chrome-host.json";
+  };
+}
diff --git a/pkgs/tools/security/browserpass/default.nix b/pkgs/tools/security/browserpass/default.nix
new file mode 100644
index 000000000000..dee0522115c1
--- /dev/null
+++ b/pkgs/tools/security/browserpass/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, lib, fetchzip }:
+let 
+  userDir = "~/.config/chromium";
+in
+  stdenv.mkDerivation rec {
+    name = "browserpass-${version}";
+
+    version = "1.0.2";
+
+    src = fetchzip {
+      url = "https://github.com/dannyvankooten/browserpass/releases/download/${version}/browserpass-linux64.zip";
+      sha256 = "1fj2siczm472xd1n5i5k08cw94q5gpisfqmvrhhwq7zdjvpcrh8y";
+      stripRoot = false;
+    };
+
+    dontBuild = true;
+
+    installPhase = ''
+      install -D browserpass-linux64 "$out/bin/browserpass"
+
+      host_file="$out/bin/browserpass"
+      sed -i -e "s!%%replace%%!$host_file!" chrome-host.json
+      sed -i -e "s!%%replace%%!$host_file!" firefox-host.json
+
+      install -D chrome-host.json "$out/etc/chrome-host.json"
+      install -D firefox-host.json "$out/etc/firefox-host.json"
+
+    '';
+
+
+    meta = with lib; {
+      maintainers = with maintainers; [ cstrahan ];
+      platforms   = ["x86_64-linux"];
+    };
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 45562df31700..8d95c61c7c63 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -543,6 +543,8 @@ with pkgs;
 
   pass = callPackage ../tools/security/pass { };
 
+  browserpass = callPackage ../tools/security/browserpass { };
+
   oracle-instantclient = callPackage ../development/libraries/oracle-instantclient { };
 
   kwakd = callPackage ../servers/kwakd { };
