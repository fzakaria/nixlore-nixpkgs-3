From: "Tyler Slabinski" <tslabinski@hyannisportresearch.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add mobile.enable option for plasma
Date: Tue, 26 Mar 2019 15:07:41 +0000
Message-ID: <58370.patch.68497dc73853@nixpkgs.nixlore.dev>
In-Reply-To: <58370@nixpkgs.nixlore.dev>
References: <58370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58370/commits/68497dc738539f66bd56f36c4149097569dfd640
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/plasma5.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index a9e55eb846ca..92fc5ce13673 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -30,6 +30,13 @@ in
         '';
       };
 
+      mobile.enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Enable support for running the Plasma Mobile shell.
+        '';
+      };
     };
 
   };
@@ -168,6 +175,7 @@ in
         ]
 
         ++ lib.optionals cfg.enableQt4Support [ pkgs.phonon-backend-gstreamer ]
+        ++ lib.optional cfg.mobile.enable plasma-phone
 
         # Optional hardware support features
         ++ lib.optional config.hardware.bluetooth.enable bluedevil
