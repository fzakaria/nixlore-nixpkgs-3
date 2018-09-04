From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/libinput: add TappingDrag option
Date: Tue, 04 Sep 2018 16:19:30 +0000
Message-ID: <46046.patch.2be3ed8e694b@nixpkgs.nixlore.dev>
In-Reply-To: <46046@nixpkgs.nixlore.dev>
References: <46046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46046/commits/2be3ed8e694bb228023ae5633ed7ddd6aee9d19f
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/hardware/libinput.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/services/x11/hardware/libinput.nix b/nixos/modules/services/x11/hardware/libinput.nix
index 072004d5dd91..9d530c92017c 100644
--- a/nixos/modules/services/x11/hardware/libinput.nix
+++ b/nixos/modules/services/x11/hardware/libinput.nix
@@ -157,6 +157,17 @@ in {
           '';
       };
 
+      tappingDrag = mkOption {
+        type = types.bool;
+        default = true;
+        description =
+          ''
+            Enables or disables drag during tapping behavior ("tap-and-drag"). When enabled, a tap
+            followed by a finger held down causes a single button down only, all motions of that finger
+            thus translate into dragging motion. Tap-and-drag requires option Tapping to be enabled.
+          '';
+      };
+
       tappingDragLock = mkOption {
         type = types.bool;
         default = true;
@@ -228,6 +239,7 @@ in {
           Option "HorizontalScrolling" "${xorgBool cfg.horizontalScrolling}"
           Option "SendEventsMode" "${cfg.sendEventsMode}"
           Option "Tapping" "${xorgBool cfg.tapping}"
+          Option "TappingDrag" "${xorgBool cfg.tappingDrag}"
           Option "TappingDragLock" "${xorgBool cfg.tappingDragLock}"
           Option "DisableWhileTyping" "${xorgBool cfg.disableWhileTyping}"
           ${cfg.additionalOptions}
