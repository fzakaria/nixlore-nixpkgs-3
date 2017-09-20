From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfs: allow setting the path to krb5.keytab
Date: Wed, 20 Sep 2017 14:37:11 +0000
Message-ID: <29581.rc139988473@nixpkgs.nixlore.dev>
In-Reply-To: <29581.patch.98a2316166cb@nixpkgs.nixlore.dev>
References: <29581@nixpkgs.nixlore.dev> <29581.patch.98a2316166cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29581#discussion_r139988473
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/nfs.nix b/nixos/modules/tasks/filesystems/nfs.nix
> @@ -85,8 +85,14 @@ in
> [...]
> +    systemd.services.auth-rpcgss-module =
> +      {
> +        unitConfig.ConditionPathExists = [ "" "/etc/krb5.keytab" ];
> +      };
> +
>      systemd.services.rpc-gssd =
>        { restartTriggers = [ nfsConfFile ];
> +        unitConfig.ConditionPathExists = [ "" "/etc/krb5.keytab" ];

The following works for me:

```
● rpc-gssd.service - RPC security service for NFS client and server
   Loaded: loaded (/nix/store/xi3w0cb8jrjw6kz136nljd8ayyh7zjyh-nfs-utils-2.1.1/etc/systemd/system/rpc-gssd.service; enabled; vendor preset: enabled)
  Drop-In: /nix/store/l5rpm0alkscccj92rj9iv8s6slgwl7ia-system-units/rpc-gssd.service.d
           └─overrides.conf
   Active: active (running) since Wed 2017-09-20 15:30:24 BST; 6min ago
 Main PID: 8241 (rpc.gssd)
    Tasks: 1 (limit: 4915)
   Memory: 1.0M
      CPU: 5ms
   CGroup: /system.slice/rpc-gssd.service
           └─8241 /nix/store/xi3w0cb8jrjw6kz136nljd8ayyh7zjyh-nfs-utils-2.1.1/bin/rpc.gssd
```
