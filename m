From: "Jamey Sharp" <jamey@minilop.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/systemd: move network targets to config/networking
Date: Wed, 19 Jun 2019 22:37:20 +0000
Message-ID: <63541.patch.77dd4510e9a7@nixpkgs.nixlore.dev>
In-Reply-To: <63541@nixpkgs.nixlore.dev>
References: <63541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63541/commits/77dd4510e9a76b32eb86fe1a553fafc42c8de4cf
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the only networking-related units that are in the list of
upstreamSystemUnits, which prevents users from configuring them out.

By analogy with network-related services like networkd, resolved, and
timesyncd, let's keep the networking targets with the settings that
configure them.
---
 nixos/modules/config/networking.nix   | 10 ++++++++++
 nixos/modules/system/boot/systemd.nix |  4 ----
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index 4b9086022ed5..e675a9ecd51a 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -8,6 +8,12 @@ let
 
   cfg = config.networking;
 
+  upstreamNetworkUnits = [
+    "network.target"
+    "network-pre.target"
+    "network-online.target"
+  ];
+
   localhostMapped4 = cfg.hosts ? "127.0.0.1" && elem "localhost" cfg.hosts."127.0.0.1";
   localhostMapped6 = cfg.hosts ? "::1"       && elem "localhost" cfg.hosts."::1";
 
@@ -214,6 +220,10 @@ in
     # Install the proxy environment variables
     environment.sessionVariables = cfg.proxy.envVars;
 
+    systemd.additionalUpstreamSystemUnits = upstreamNetworkUnits;
+
+    systemd.targets.network-online.wantedBy = [ "multi-user.target" ];
+
   };
 
 }
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index cf35504e5182..b5d1b45574c7 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -19,9 +19,6 @@ let
       "exit.target"
       "graphical.target"
       "multi-user.target"
-      "network.target"
-      "network-pre.target"
-      "network-online.target"
       "nss-lookup.target"
       "nss-user-lookup.target"
       "time-sync.target"
@@ -937,7 +934,6 @@ in
     systemd.services.systemd-journald.stopIfChanged = false;
     systemd.targets.local-fs.unitConfig.X-StopOnReconfiguration = true;
     systemd.targets.remote-fs.unitConfig.X-StopOnReconfiguration = true;
-    systemd.targets.network-online.wantedBy = [ "multi-user.target" ];
     systemd.services.systemd-binfmt.wants = [ "proc-sys-fs-binfmt_misc.mount" ];
 
     # Don't bother with certain units in containers.
