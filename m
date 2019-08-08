From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] fixup! fixup! fixup! installer: Don't run graphical installer ISOs as root
Date: Thu, 08 Aug 2019 04:25:09 +0000
Message-ID: <66313.patch.64b666a7645b@nixpkgs.nixlore.dev>
In-Reply-To: <66313@nixpkgs.nixlore.dev>
References: <66313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66313/commits/64b666a7645b2c39ec7caab856561ffed600c74d
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixup the release note.
---
 nixos/doc/manual/release-notes/rl-1909.xml                    | 4 ++--
 .../installer/cd-dvd/installation-cd-graphical-plasma5.nix    | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
index ad7edd761612..e1debff859c4 100644
--- a/nixos/doc/manual/release-notes/rl-1909.xml
+++ b/nixos/doc/manual/release-notes/rl-1909.xml
@@ -35,8 +35,8 @@
    </listitem>
    <listitem>
     <para>
-     The installer is no longer running the graphical session as root.
-     To gain root privileges in the graphical session use <literal>sudo</literal> without a password.
+     The installer now uses a less privileged <literal>live</literal> user whereas before we logged in as root.
+     To gain root privileges use <literal>sudo</literal> without a password.
     </para>
   </listitem>
   <listitem>
diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix
index d010f5264ffd..32b32d8a37d0 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-plasma5.nix
@@ -1,5 +1,5 @@
 # This module defines a NixOS installation CD that contains X11 and
-# KDE 5.
+# Plasma 5.
 
 { config, lib, pkgs, ... }:
 
