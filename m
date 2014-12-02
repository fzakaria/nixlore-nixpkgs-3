From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fstab: Don't generate swap devices
Date: Tue, 02 Dec 2014 10:45:44 +0000
Message-ID: <5202.patch.753c043725db@nixpkgs.nixlore.dev>
In-Reply-To: <5202@nixpkgs.nixlore.dev>
References: <5202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5202/commits/753c043725db718e283e50ceb2a7c844a0dda8bd
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is intended to be a temporary change to prevent transient failures
in the installer tests. The change should be fine for most users since
systemd will automount swap devices as they appear to the system whether
they are defined or not.

Revert this change when upstream has fixed the swap bug causing the
transient failures starting in v217.
---
 nixos/modules/tasks/filesystems.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index 64a20034f3cc..d1e95f2f0d33 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -160,9 +160,9 @@ in
         )}
 
         # Swap devices.
-        ${flip concatMapStrings config.swapDevices (sw:
-            "${sw.device} none swap${prioOption sw.priority}\n"
-        )}
+        #${flip concatMapStrings config.swapDevices (sw:
+        #    "${sw.device} none swap${prioOption sw.priority}\n"
+        #)}
       '';
 
     # Provide a target that pulls in all filesystems.
