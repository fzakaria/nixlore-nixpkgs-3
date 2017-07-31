From: =?utf-8?q?Bastian_K=C3=B6cher?= <git@kchr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Kdeconnect: Minor fixes and improvements
Date: Mon, 31 Jul 2017 17:12:38 +0000
Message-ID: <27806.patch.9cc8598e51ef@nixpkgs.nixlore.dev>
In-Reply-To: <27806@nixpkgs.nixlore.dev>
References: <27806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27806/commits/9cc8598e51ef6c4060aeb9cac17863785c73bc95
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Adds sshfs as runtime dependency with makeWrapper
- Adds programs.kdeconnect to open required UDP/TCP ports
---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/kdeconnect.nix         | 27 +++++++++++++++++++
 pkgs/applications/misc/kdeconnect/default.nix |  7 +++++
 3 files changed, 35 insertions(+)
 create mode 100644 nixos/modules/programs/kdeconnect.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e7dea5cb9dad..960afe01742e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -86,6 +86,7 @@
   ./programs/info.nix
   ./programs/java.nix
   ./programs/kbdlight.nix
+  ./programs/kdeconnect.nix
   ./programs/light.nix
   ./programs/man.nix
   ./programs/mosh.nix
diff --git a/nixos/modules/programs/kdeconnect.nix b/nixos/modules/programs/kdeconnect.nix
new file mode 100644
index 000000000000..8fb32a7cf00f
--- /dev/null
+++ b/nixos/modules/programs/kdeconnect.nix
@@ -0,0 +1,27 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+
+  cfg  = config.programs.kdeconnect;
+
+in
+{
+  options.programs.kdeconnect = {
+    enable = mkOption {
+      description = ''
+        KDE Connect provides several features to integrate your phone and your computer.
+        Enabling KDE Connect will install it and open the required UDP and TCP ports.
+      '';
+      default = false;
+      type = lib.types.bool;
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = with pkgs; [ kdeconnect ];
+    networking.firewall.allowedUDPPortRanges = [ { from = 1714; to = 1764; } ];
+    networking.firewall.allowedTCPPortRanges = [ { from = 1714; to = 1764; } ];
+  };
+}
diff --git a/pkgs/applications/misc/kdeconnect/default.nix b/pkgs/applications/misc/kdeconnect/default.nix
index 0d8db33bc178..1c3f2939ef19 100644
--- a/pkgs/applications/misc/kdeconnect/default.nix
+++ b/pkgs/applications/misc/kdeconnect/default.nix
@@ -12,6 +12,8 @@
 , libfakekey
 , libXtst
 , qtx11extras
+, sshfs-fuse
+, makeWrapper
 }:
 
 stdenv.mkDerivation rec {
@@ -34,10 +36,15 @@ stdenv.mkDerivation rec {
     libfakekey
     libXtst
     qtx11extras
+    makeWrapper
   ];
 
   nativeBuildInputs = [ extra-cmake-modules ];
 
+  postInstall = ''
+    wrapProgram $out/lib/libexec/kdeconnectd --prefix PATH : ${lib.makeBinPath [ sshfs-fuse ]}
+  '';
+
   meta = {
     description = "KDE Connect provides several features to integrate your phone and your computer";
     license = with lib.licenses; [ gpl2 ];
