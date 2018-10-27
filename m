From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/gnupg: add option for setting pinentry flavours
Date: Sat, 27 Oct 2018 14:28:33 +0000
Message-ID: <49270.patch.7c67829070db@nixpkgs.nixlore.dev>
In-Reply-To: <49270@nixpkgs.nixlore.dev>
References: <49270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49270/commits/7c67829070dbf75972589bd9b828a383e029c4e1
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installer/tools/nixos-generate-config.pl  |  6 +++-
 nixos/modules/programs/gnupg.nix              | 34 +++++++++++++++++++
 2 files changed, 39 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
index b70faa380e54..776647f2c2ef 100644
--- a/nixos/modules/installer/tools/nixos-generate-config.pl
+++ b/nixos/modules/installer/tools/nixos-generate-config.pl
@@ -596,7 +596,11 @@ $bootLoaderConfig
   # Some programs need SUID wrappers, can be configured further or are
   # started in user sessions.
   # programs.mtr.enable = true;
-  # programs.gnupg.agent = { enable = true; enableSSHSupport = true; };
+  # programs.gnupg.agent = {
+  #   enable = true;
+  #   enableSSHSupport = true;
+  #   flavour = "gtk2";
+  # };
 
   # List services that you want to enable:
 
diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
index addc9dcca87e..21a64dad9ac7 100644
--- a/nixos/modules/programs/gnupg.nix
+++ b/nixos/modules/programs/gnupg.nix
@@ -6,6 +6,19 @@ let
 
   cfg = config.programs.gnupg;
 
+  xserverCfg = config.services.xserver;
+
+  defaultPinentryFlavour =
+    if xserverCfg.desktopManager.gnome3.enable then
+      "gnome3"
+    else if xserverCfg.desktopManager.lxqt.enable
+         || xserverCfg.desktopManager.plasma5.enable then
+      "qt"
+    else if xserverCfg.xserver.enable then
+      "gtk2"
+    else
+      null;
+
 in
 
 {
@@ -45,6 +58,17 @@ in
       '';
     };
 
+    agent.pinentryFlavour = mkOption {
+      type = types.nullOr (types.enum pkgs.pinentry.flavours);
+      example = "gtk2";
+      description = ''
+        Which pinentry interface to use. If not null, the path to the
+        pinentry binary will be passed to gpg-agent via commandline and
+        thus overrides the pinentry option in gpg-agent.conf in the user's
+        home directory.
+      '';
+    };
+
     dirmngr.enable = mkOption {
       type = types.bool;
       default = false;
@@ -55,6 +79,16 @@ in
   };
 
   config = mkIf cfg.agent.enable {
+    programs.gnupg.agent.pinentryFlavour = mkDefault defaultPinentryFlavour;
+
+    # This overrides the systemd user unit shipped with the gnupg package
+    systemd.user.services.gpg-agent = mkIf (cfg.agent.pinentryFlavour != null) {
+      serviceConfig.ExecStart = [ "" ''
+        ${pkgs.gnupg}/bin/gpg-agent --supervised \
+          --pinentry-program ${pkgs.pinentry.${cfg.agent.pinentryFlavour}}/bin/pinentry
+      '' ];
+    };
+
     systemd.user.sockets.gpg-agent = {
       wantedBy = [ "sockets.target" ];
     };
