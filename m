From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mysql: split database provisioning into a separate systemd unit
Date: Mon, 10 Aug 2020 06:49:05 +0000
Message-ID: <81432.rc467714568@nixpkgs.nixlore.dev>
In-Reply-To: <81432.rc467545663@nixpkgs.nixlore.dev>
References: <81432@nixpkgs.nixlore.dev> <81432.rc467545663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81432#discussion_r467714568
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -438,72 +510,64 @@ in
> [...]
> +
> +      serviceConfig = mkMerge [
> +        commonServiceConfig
> +        {
> +          Type = "oneshot";
> +          RemainAfterExit = true;
> +        }
> +      ];

This variant also works:
```
diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index e0573b1676a..8ef1377fdfa 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -17,6 +17,14 @@ let
   );

   commonServiceConfig = {
+    # User and group
+    User = cfg.user;
+    Group = cfg.group;
+    # Runtime directory and mode
+    RuntimeDirectory = "mysqld";
+    RuntimeDirectoryMode = "0755";
+    # Access write directories
+    ReadWritePaths = [ cfg.dataDir ];
     # Capabilities
     CapabilityBoundingSet = "";
     # Security
@@ -436,12 +444,6 @@ in
           Type = if isMariaDB then "notify" else "simple";
           Restart = "on-abort";
           RestartSec = "5s";
-          User = cfg.user;
-          Group = cfg.group;
-          RuntimeDirectory = "mysqld";
-          RuntimeDirectoryMode = "0755";
-          # Access write directories
-          ReadWritePaths = [ cfg.dataDir ];

           # The last two environment variables are used for starting Galera clusters
           ExecStart = "${cfg.package}/bin/mysqld --defaults-file=/etc/my.cnf ${mysqldOptions} $_WSREP_NEW_CLUSTER $_WSREP_START_POSITION";
```
