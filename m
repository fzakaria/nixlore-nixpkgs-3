From: "*Kim Zick (rummik)" <k@9k1.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mailspring: init at 1.6.3
Date: Tue, 24 Sep 2019 21:16:52 +0000
Message-ID: <69384.patch.84472594b0b3@nixpkgs.nixlore.dev>
In-Reply-To: <69384@nixpkgs.nixlore.dev>
References: <69384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69384/commits/84472594b0b364c0acc8e56d349fe051d5c92377
X-GitHub-Login: rummik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/mailspring.nix         | 35 +++++++++++
 .../mailreaders/mailspring/default.nix        | 59 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 97 insertions(+)
 create mode 100644 nixos/modules/programs/mailspring.nix
 create mode 100644 pkgs/applications/networking/mailreaders/mailspring/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 79c72fc14224..5403be5a19d3 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -127,6 +127,7 @@
   ./programs/kbdlight.nix
   ./programs/less.nix
   ./programs/light.nix
+  ./programs/mailspring.nix
   ./programs/mosh.nix
   ./programs/mininet.nix
   ./programs/mtr.nix
diff --git a/nixos/modules/programs/mailspring.nix b/nixos/modules/programs/mailspring.nix
new file mode 100644
index 000000000000..3b09b0e83648
--- /dev/null
+++ b/nixos/modules/programs/mailspring.nix
@@ -0,0 +1,35 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg = config.programs.mailspring;
+
+in
+
+{
+  options = {
+    programs.mailspring = {
+
+      enable = mkEnableOption ''
+        mailspring - A beautiful, fast and maintained fork of Nylas Mail by one of the original authors
+      '';
+
+      gnome3-keyring = mkOption {
+        type = types.bool;
+        default = true;
+        description = "Enable gnome3 keyring for mailspring.";
+      };
+    };
+  };
+
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.mailspring ];
+
+    services.gnome3.gnome-keyring = mkIf cfg.gnome3-keyring {
+      enable = true;
+    };
+  };
+}
diff --git a/pkgs/applications/networking/mailreaders/mailspring/default.nix b/pkgs/applications/networking/mailreaders/mailspring/default.nix
new file mode 100644
index 000000000000..7de3aa24b43b
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/mailspring/default.nix
@@ -0,0 +1,59 @@
+{ stdenv, fetchurl, autoPatchelfHook,
+  atomEnv, cups, db53, dpkg, gtk2, libkrb5, openssl, udev
+}:
+
+stdenv.mkDerivation rec {
+  name = "${pname}-${version}";
+  pname = "mailspring";
+  version = "1.6.3";
+
+  src = fetchurl {
+    url = "https://github.com/Foundry376/Mailspring/releases/download/${version}/mailspring-${version}-amd64.deb";
+    sha256 = "0lahvfvxwqbnp12qqc6pzbv5vnr3fr9i11af8lqrdjsd1ylsb73r";
+  };
+
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    atomEnv.packages
+    cups
+    db53
+    libkrb5
+  ];
+
+  runtimeDependencies = [
+    openssl
+    udev.lib
+  ];
+
+  unpackPhase = /* sh */ ''
+    dpkg -x $src .
+  '';
+
+  installPhase = /* sh */ ''
+    mkdir -p $out/{bin,lib}
+    cp -ar ./usr/share $out
+    ln -s $out/share/mailspring/mailspring $out/bin/mailspring
+    ln -s ${openssl.out}/lib/libcrypto.so $out/lib/libcrypto.so.1.0.0
+  '';
+
+  postFixup = /* sh */ ''
+    substituteInPlace $out/share/applications/mailspring.desktop \
+      --replace /usr/bin $out/bin
+
+    mv $out/share/mailspring/resources/app.asar.unpacked/mailsync.bin \
+       $out/share/mailspring/resources/app.asar.unpacked/mailsync
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A beautiful, fast and maintained fork of Nylas Mail by one of the original authors";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ ];
+    homepage = https://getmailspring.com;
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 449037d253fc..18f22dbb5bcd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24836,4 +24836,6 @@ in
   uhubctl = callPackage ../tools/misc/uhubctl {};
 
   kodelife = callPackage ../applications/graphics/kodelife {};
+
+  mailspring = callPackage ../applications/networking/mailreaders/mailspring {};
 }
