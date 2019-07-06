From: "Gemini Lasswell" <gazally@runbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zerotierone: Sandbox the systemd service
Date: Sat, 06 Jul 2019 14:43:29 +0000
Message-ID: <64384.patch.19b714c4ef4a@nixpkgs.nixlore.dev>
In-Reply-To: <64384@nixpkgs.nixlore.dev>
References: <64384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64384/commits/19b714c4ef4a0051ab12a2732750ae2998ee1e29
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/zerotierone.nix       | 31 +++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
index 764af3846fe5..afaa0c8117fa 100644
--- a/nixos/modules/services/networking/zerotierone.nix
+++ b/nixos/modules/services/networking/zerotierone.nix
@@ -39,20 +39,47 @@ in
     systemd.services.zerotierone = {
       description = "ZeroTierOne";
       path = [ cfg.package ];
+      confinement = {
+        enable = true;
+        packages = [ pkgs.coreutils ];
+        mode = "chroot-only";
+      };
       bindsTo = [ "network-online.target" ];
       after = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
       preStart = ''
         mkdir -p /var/lib/zerotier-one/networks.d
-        chmod 700 /var/lib/zerotier-one
-        chown -R root:root /var/lib/zerotier-one
       '' + (concatMapStrings (netId: ''
         touch "/var/lib/zerotier-one/networks.d/${netId}.conf"
       '') cfg.joinNetworks);
+
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/zerotier-one -p${toString cfg.port}";
         Restart = "always";
         KillMode = "process";
+        StateDirectory = "zerotier-one";
+        StateDirectoryMode = "0700";
+
+        CapabilityBoundingSet = "CAP_NET_ADMIN CAP_NET_RAW";
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        ProtectControlGroups = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        RestrictAddressFamilies = "AF_UNIX AF_INET AF_INET6 AF_NETLINK";
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        SystemCallFilter = "~@clock @cpu-emulation @debug @keyring @module @mount @obsolete @raw-io @resources";
+
+        # If either of these is set, zerotier-one v1.1.12 fails on a
+        # pthread_create call.
+        DynamicUser = false;  # If true, requires -U flag to zerotier-one.
+        MemoryDenyWriteExecute = false;
+
+        # If this is set, zerotier-one v1.1.12 fails on an ioctl call
+        # to configure its network device for TAP operation.
+        PrivateUsers = false;
       };
     };
 
