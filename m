From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] networking.usePredictableInterfaceNames: document new behavior (update)
Date: Sun, 22 Apr 2018 09:26:54 +0000
Message-ID: <39329.patch.381ba55bf0bd@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329/commits/381ba55bf0bd30e76118d30ea28bb35152a9381c
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/udev.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index 27756cb3c50b..5094be3997fa 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -266,9 +266,9 @@ in
         change randomly across reboots; for instance, you may find
         <literal>eth0</literal> and <literal>eth1</literal> flipping
         unpredictably.
-        For newer configurations with <literal>system.stateVersion >= 18.09</literal>,
-        interfaces are renamed to predictable names in Stage 1 (initrd), and
-        changing this option's value requires a reboot to take effect.
+        For configurations with <literal>system.stateVersion >= 18.09</literal>,
+        interfaces are renamed to predictable names in Stage 1 (initrd).
+        Changing this option's value may require a reboot to take effect.
       '';
     };
 
