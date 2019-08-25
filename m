From: "Alex Rice" <alexrice999@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/36] environment.etc change type: pam_mount.nix
Date: Sun, 25 Aug 2019 18:41:00 +0000
Message-ID: <67458.patch.b355e9bb4d48@nixpkgs.nixlore.dev>
In-Reply-To: <67458@nixpkgs.nixlore.dev>
References: <67458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67458/commits/b355e9bb4d4836755b5f0d20f16c25bdb370433f
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/pam_mount.nix | 53 +++++++++++++---------------
 1 file changed, 25 insertions(+), 28 deletions(-)

diff --git a/nixos/modules/security/pam_mount.nix b/nixos/modules/security/pam_mount.nix
index 8b131c54a2a5..fafb17f43edb 100644
--- a/nixos/modules/security/pam_mount.nix
+++ b/nixos/modules/security/pam_mount.nix
@@ -36,37 +36,34 @@ in
   config = mkIf (cfg.enable || anyPamMount) {
 
     environment.systemPackages = [ pkgs.pam_mount ];
-    environment.etc = [{
-      target = "security/pam_mount.conf.xml";
-      source =
-        let
-          extraUserVolumes = filterAttrs (n: u: u.cryptHomeLuks != null) config.users.users;
-          userVolumeEntry = user: "<volume user=\"${user.name}\" path=\"${user.cryptHomeLuks}\" mountpoint=\"${user.home}\" />\n";
-        in
-         pkgs.writeText "pam_mount.conf.xml" ''
-          <?xml version="1.0" encoding="utf-8" ?>
-          <!DOCTYPE pam_mount SYSTEM "pam_mount.conf.xml.dtd">
-          <!-- auto generated from Nixos: modules/config/users-groups.nix -->
-          <pam_mount>
-          <debug enable="0" />
+    environment.etc."security/pam_mount.conf.xml".source =
+      let
+        extraUserVolumes = filterAttrs (n: u: u.cryptHomeLuks != null) config.users.users;
+        userVolumeEntry = user: "<volume user=\"${user.name}\" path=\"${user.cryptHomeLuks}\" mountpoint=\"${user.home}\" />\n";
+      in
+      pkgs.writeText "pam_mount.conf.xml" ''
+        <?xml version="1.0" encoding="utf-8" ?>
+        <!DOCTYPE pam_mount SYSTEM "pam_mount.conf.xml.dtd">
+        <!-- auto generated from Nixos: modules/config/users-groups.nix -->
+        <pam_mount>
+        <debug enable="0" />
 
-          ${concatStrings (map userVolumeEntry (attrValues extraUserVolumes))}
-          ${concatStringsSep "\n" cfg.extraVolumes}
+        ${concatStrings (map userVolumeEntry (attrValues extraUserVolumes))}
+        ${concatStringsSep "\n" cfg.extraVolumes}
 
-          <!-- if activated, requires ofl from hxtools to be present -->
-          <logout wait="0" hup="no" term="no" kill="no" />
-          <!-- set PATH variable for pam_mount module -->
-          <path>${pkgs.utillinux}/bin</path>
-          <!-- create mount point if not present -->
-          <mkmountpoint enable="1" remove="true" />
+        <!-- if activated, requires ofl from hxtools to be present -->
+        <logout wait="0" hup="no" term="no" kill="no" />
+        <!-- set PATH variable for pam_mount module -->
+        <path>${pkgs.utillinux}/bin</path>
+        <!-- create mount point if not present -->
+        <mkmountpoint enable="1" remove="true" />
 
-          <!-- specify the binaries to be called -->
-          <cryptmount>${pkgs.pam_mount}/bin/mount.crypt %(VOLUME) %(MNTPT)</cryptmount>
-          <cryptumount>${pkgs.pam_mount}/bin/umount.crypt %(MNTPT)</cryptumount>
-          <pmvarrun>${pkgs.pam_mount}/bin/pmvarrun -u %(USER) -o %(OPERATION)</pmvarrun>
-          </pam_mount>
-          '';
-    }];
+        <!-- specify the binaries to be called -->
+        <cryptmount>${pkgs.pam_mount}/bin/mount.crypt %(VOLUME) %(MNTPT)</cryptmount>
+        <cryptumount>${pkgs.pam_mount}/bin/umount.crypt %(MNTPT)</cryptumount>
+        <pmvarrun>${pkgs.pam_mount}/bin/pmvarrun -u %(USER) -o %(OPERATION)</pmvarrun>
+        </pam_mount>
+      '';
 
   };
 }
