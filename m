From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma5: improve kbuildsycoca activation script
Date: Sat, 18 Aug 2018 01:13:16 +0000
Message-ID: <45290.patch.93f96ad4374e@nixpkgs.nixlore.dev>
In-Reply-To: <45290@nixpkgs.nixlore.dev>
References: <45290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45290/commits/93f96ad4374e915be5dc3be93b5eb6856cff8417
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* silence normal output from the command

* avoid running it when the data it wants to update is encrypted

* specify explicit bash in kbuildsycoca5 su command

  when the activation script runs at boot time, the users' default
  shells (typically /run/current-system/sw/bin/bash) will not be
  available.  instead, specify an explicit store path for bash.

follow-on to #42910 and #44544
---
 .../services/x11/desktop-managers/plasma5.nix | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index 83d1957a646a..085fdcdd95a1 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -222,9 +222,27 @@ in
       security.pam.services.slim.enableKwallet = true;
 
       # Update the start menu for each user that has `isNormalUser` set.
+      # Silence normal output from the command, incl. grep exit-code hackery
+      # Avoid attempting to run it when the data it wants to update is encrypted
       system.activationScripts.plasmaSetup = stringAfter [ "users" "groups" ]
         (concatStringsSep "\n"
-          (mapAttrsToList (name: value: "${pkgs.su}/bin/su ${name} -c ${pkgs.libsForQt5.kservice}/bin/kbuildsycoca5")
+          (mapAttrsToList (name: value: ''
+            if [ -h /home/${name}/.ecryptfs ]; then
+              echo warning: KDE menus not updated for user ${name} due to an ecryptfs home directory. \
+              have that user run kbuildsycoca5 manually.
+            else
+              ${pkgs.su}/bin/su \
+                -s ${pkgs.bash}/bin/bash \
+                ${name} \
+                -c ${pkgs.libsForQt5.kservice}/bin/kbuildsycoca5 \
+              2>&1 \
+              | \
+              ( ${pkgs.gnugrep}/bin/egrep \
+                  -v 'XDG_RUNTIME_DIR not set, defaulting to|^kbuildsycoca5 running...$' \
+                || [[ $? == 1 ]]
+              )
+            fi;
+          '')
             (filterAttrs (n: v: v.isNormalUser) config.users.users)));
     })
   ];
