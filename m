From: "Frank Doepper" <woffs@woffs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rdnssd: fix service
Date: Sat, 14 Apr 2018 17:52:26 +0000
Message-ID: <38944.patch.8b6e505b78d5@nixpkgs.nixlore.dev>
In-Reply-To: <38944@nixpkgs.nixlore.dev>
References: <38944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38944/commits/8b6e505b78d53a2a1813bb59f724e1661c2b3c98
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rdnssd did not start properly in 18.03:

  Starting RDNSS daemon...
  rdnssd.service: Permission denied while opening PID file or unsafe symlink chain: /run/rdnssd/rdnssd.pid
  rdnssd.service: Start operation timed out. Terminating.
  rdnssd.service: Failed with result 'timeout'.
  Failed to start RDNSS daemon.

Leaving /run/rdnssd owned by root and moving resolv.conf into a separate
subdir owned by rdnssd fixes this.
---
 nixos/modules/services/networking/rdnssd.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/rdnssd.nix b/nixos/modules/services/networking/rdnssd.nix
index a102242eae71..a8b005cf41cf 100644
--- a/nixos/modules/services/networking/rdnssd.nix
+++ b/nixos/modules/services/networking/rdnssd.nix
@@ -42,13 +42,14 @@ in
 
       preStart = ''
         # Create the proper run directory
-        mkdir -p /run/rdnssd
-        touch /run/rdnssd/resolv.conf
-        chown -R rdnssd /run/rdnssd
+        mkdir -p /run/rdnssd/resolv
+        touch /run/rdnssd/resolv/resolv.conf
+        chown root /run/rdnssd
+        chown -R rdnssd /run/rdnssd/resolv
 
         # Link the resolvconf interfaces to rdnssd
         rm -f /run/resolvconf/interfaces/rdnssd
-        ln -s /run/rdnssd/resolv.conf /run/resolvconf/interfaces/rdnssd
+        ln -s /run/rdnssd/resolv/resolv.conf /run/resolvconf/interfaces/rdnssd
         ${mergeHook}
       '';
 
@@ -58,7 +59,7 @@ in
       '';
 
       serviceConfig = {
-        ExecStart = "@${pkgs.ndisc6}/bin/rdnssd rdnssd -p /run/rdnssd/rdnssd.pid -r /run/rdnssd/resolv.conf -u rdnssd -H ${mergeHook}";
+        ExecStart = "@${pkgs.ndisc6}/bin/rdnssd rdnssd -p /run/rdnssd/rdnssd.pid -r /run/rdnssd/resolv/resolv.conf -u rdnssd -H ${mergeHook}";
         Type = "forking";
         PIDFile = "/run/rdnssd/rdnssd.pid";
       };
