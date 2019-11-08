From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: remove redundant dependency on network.target
Date: Fri, 08 Nov 2019 19:01:52 +0000
Message-ID: <73061.c551950566@nixpkgs.nixlore.dev>
In-Reply-To: <73061@nixpkgs.nixlore.dev>
References: <73061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73061#issuecomment-551950566
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli 
How to coreect this variant?
```
diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
index 055508a3224..cbdb5b03b9c 100644
--- a/nixos/modules/services/network-filesystems/samba.nix
+++ b/nixos/modules/services/network-filesystems/samba.nix
@@ -42,9 +42,10 @@ let
   # This may include nss_ldap, needed for samba if it has to use ldap.
   nssModulesPath = config.system.nssModules.path;

-  daemonService = appName: args:
+  daemonService = appName: args: test1:
     { description = "Samba Service Daemon ${appName}";

+      after = [ "${test1}" ];
       requiredBy = [ "samba.target" ];
       partOf = [ "samba.target" ];

@@ -234,7 +235,7 @@ in
           # Refer to https://github.com/samba-team/samba/tree/master/packaging/systemd
           # for correct use with systemd
           services = {
-            samba-smbd = daemonService "smbd" "";
+            samba-smbd = if cfg.enableNmbd then (daemonService "smbd" "" "samba-nmbd.service") else (daemonService "smbd" "" "");
             samba-nmbd = mkIf cfg.enableNmbd (daemonService "nmbd" "");
             samba-winbindd = mkIf cfg.enableWinbindd (daemonService "winbindd" "");
             samba-setup = {

```
```
error: cannot coerce a set to a string, at /home/user/works/src-nix/nixpkgs/nixos/modules/services/network-filesystems/samba.nix:48:18
```
