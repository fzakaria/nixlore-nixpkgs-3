From: "Robert Klotzner" <robert.klotzner@gmx.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: libinput use mkEnableOption
Date: Sat, 27 Feb 2016 06:41:15 +0000
Message-ID: <13499.patch.e361cdd5c39d@nixpkgs.nixlore.dev>
In-Reply-To: <13499@nixpkgs.nixlore.dev>
References: <13499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13499/commits/e361cdd5c39d98c5371c1bb0b7982c597b583adf
X-GitHub-Login: eskimor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/hardware/libinput.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/nixos/modules/services/x11/hardware/libinput.nix b/nixos/modules/services/x11/hardware/libinput.nix
index fb9e24160e9f..12cc1e7e6460 100644
--- a/nixos/modules/services/x11/hardware/libinput.nix
+++ b/nixos/modules/services/x11/hardware/libinput.nix
@@ -10,12 +10,7 @@ in {
 
     services.xserver.libinput = {
 
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        example = true;
-        description = "Whether to enable libinput support.";
-      };
+      enable = mkEnableOption "libinput";
 
       dev = mkOption {
         type = types.nullOr types.str;
