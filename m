From: "Konstantin" <konstantin.khokhlov@asergis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] nixos/plasma5: add option to switch on/off online accounts support
Date: Tue, 08 Oct 2019 15:30:37 +0000
Message-ID: <70754.patch.1ea273cd95f4@nixpkgs.nixlore.dev>
In-Reply-To: <70754@nixpkgs.nixlore.dev>
References: <70754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70754/commits/1ea273cd95f46c7ab5370a5e62b108692055d773
X-GitHub-Login: konstantinous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the only way to inject variables into user environment since
sidnon daemon requires a path to it's plugins and extensions. By default
it looks for plugins inside the directory in which it's binary is located
---
 .../services/x11/desktop-managers/plasma5.nix | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index 60ef0159ff1a..07b2790d4d5c 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -158,6 +158,8 @@ in
         example = "vlc";
         description = "Phonon audio backend to install.";
       };
+
+      enableOnlineAccounts = mkEnableOption "Enable integration with online services";
     };
 
   };
@@ -340,6 +342,26 @@ in
       # Update the start menu for each user that is currently logged in
       system.userActivationScripts.plasmaSetup = activationScript;
     })
+
+   # Online acoounts integration
+   (mkIf cfg.enableOnlineAccounts {
+     environment.variables.SSO_PLUGINS_DIR = ["/run/current-system/sw/lib/signon"];
+     environment.variables.SSO_EXTENSIONS_DIR = ["/run/current-system/sw/lib/signon/extensions"];
+     environment.systemPackages = [
+       libsForQt5.signond
+       libsForQt5.signon-ui
+       libsForQt5.signon-plugin-oauth2
+       kdeApplications.ktp-accounts-kcm
+       kdeApplications.kaccounts-providers
+       kdeApplications.kaccounts-integration
+       kdeApplications.signon-kwallet-extension
+       pkgs.kio-gdrive
+       pkgs.telepathy-mission-control
+       pkgs.telepathy-haze
+       pkgs.telepathy-gabble
+       pkgs.telepathy-idle
+     ];
+   })
   ];
 
 }
