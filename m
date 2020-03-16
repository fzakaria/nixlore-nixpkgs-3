From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce, mate: preferences not shown in menu
Date: Mon, 16 Mar 2020 00:00:16 +0000
Message-ID: <82571.c599284094@nixpkgs.nixlore.dev>
In-Reply-To: <82571@nixpkgs.nixlore.dev>
References: <82571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82571#issuecomment-599284094
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the following changes in the services they work again:
``` patch
From 679a9d132d37a39154b128085e9a32454e5daba3 Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?Jos=C3=A9=20Romildo=20Malaquias?= <malaquias@gmail.com>
Date: Sun, 15 Mar 2020 20:54:03 -0300
Subject: [PATCH] xfce, mate: unset XDG_CURRENT_DESKTOP

XDG_CURRENT_DESKTOP is being incorrectly set to the desktop name in
lowercase, and is not being obeyed when building the menu: items with
OnlyShowIn does not appear.
---
 nixos/modules/services/x11/desktop-managers/mate.nix | 4 ++++
 nixos/modules/services/x11/desktop-managers/xfce.nix | 1 +
 2 files changed, 5 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/mate.nix b/nixos/modules/services/x11/desktop-managers/mate.nix
index 910a246d776..d12cdcb02e8 100644
--- a/nixos/modules/services/x11/desktop-managers/mate.nix
+++ b/nixos/modules/services/x11/desktop-managers/mate.nix
@@ -69,6 +69,10 @@ in
         # Add mate-control-center paths to some XDG variables because its schemas are needed by mate-settings-daemon, and mate-settings-daemon is a dependency for mate-control-center (that is, they are mutually recursive)
         ${addToXDGDirs pkgs.mate.mate-control-center}
 
+        unset XDG_CURRENT_DESKTOP
+        # or
+        # export XDG_CURRENT_DESKTOP=MATE
+
         ${pkgs.mate.mate-session-manager}/bin/mate-session ${optionalString cfg.debug "--debug"} &
         waitPID=$!
       '';
diff --git a/nixos/modules/services/x11/desktop-managers/xfce.nix b/nixos/modules/services/x11/desktop-managers/xfce.nix
index a08b1947f65..80009f4eae4 100644
--- a/nixos/modules/services/x11/desktop-managers/xfce.nix
+++ b/nixos/modules/services/x11/desktop-managers/xfce.nix
@@ -131,6 +131,7 @@ in
       name = "xfce";
       bgSupport = true;
       start = ''
+        unset XDG_CURRENT_DESKTOP
         ${pkgs.runtimeShell} ${pkgs.xfce.xfce4-session.xinitrc} &
         waitPID=$!
       '';
-- 
2.25.1
```
cc @worldofpeace @jtojnar
