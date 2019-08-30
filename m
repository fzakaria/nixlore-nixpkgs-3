From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/displayManager.slim: fix slimlock themes by importing SLIM_THEMESDIR variables to user systemd session.
Date: Fri, 30 Aug 2019 07:58:31 +0000
Message-ID: <67751.patch.2a8cfcf4e08b@nixpkgs.nixlore.dev>
In-Reply-To: <67751@nixpkgs.nixlore.dev>
References: <67751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67751/commits/2a8cfcf4e08be36d402166f16675cec08d58a455
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/display-managers/slim.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/x11/display-managers/slim.nix b/nixos/modules/services/x11/display-managers/slim.nix
index 124660a43f07..79a86bae7f00 100644
--- a/nixos/modules/services/x11/display-managers/slim.nix
+++ b/nixos/modules/services/x11/display-managers/slim.nix
@@ -141,6 +141,10 @@ in
         # Export the config/themes for slimlock.
         export SLIM_THEMESDIR=${slimThemesDir}
       '';
+    # This is required to use slimlock with xautolock.
+    services.xserver.displayManager.importedVariables = [
+      "SLIM_THEMESDIR"
+    ];
 
     # Allow null passwords so that the user can login as root on the
     # installation CD.
