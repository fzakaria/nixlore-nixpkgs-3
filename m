From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfs: allow setting the path to krb5.keytab
Date: Fri, 22 Sep 2017 00:05:17 +0000
Message-ID: <29581.rc140387380@nixpkgs.nixlore.dev>
In-Reply-To: <29581.rc139988473@nixpkgs.nixlore.dev>
References: <29581@nixpkgs.nixlore.dev> <29581.rc139988473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29581#discussion_r140387380
X-GitHub-Login: eqyiel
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

Oh, @Mic92 when I built your fork and it still didn't work I realised it was because I had this line in `configuration.nix`: 

```
systemd.services.rpc-gssd.unitConfig.ConditionPathExists = lib.mkForce "/etc/krb5.keytab";
``` 

Which was clobbering your solution.

I don't understand why the first empty string resets `ConditionPathExists`, but your solution works for me:

```
eqyiel@ayanami ~ % systemctl cat rpc-gssd
# /nix/store/i50nrgfy858ni0lnmr2my8hfi44ybhp0-nfs-utils-2.1.1/etc/systemd/system/rpc-gssd.service
[Unit]
Description=RPC security service for NFS client and server
DefaultDependencies=no
Conflicts=umount.target
Requires=var-lib-nfs-rpc_pipefs.mount
After=var-lib-nfs-rpc_pipefs.mount

ConditionPathExists=/nix/store/i50nrgfy858ni0lnmr2my8hfi44ybhp0-nfs-utils-2.1.1/etc/krb5.keytab

PartOf=nfs-utils.service

[Service]
Type=forking
ExecStart=/nix/store/i50nrgfy858ni0lnmr2my8hfi44ybhp0-nfs-utils-2.1.1/bin/rpc.gssd

# /nix/store/5k85as002j1bbjb74lxvlixqr9mhbqsc-system-units/rpc-gssd.service.d/overrides.conf
[Unit]
ConditionPathExists=
ConditionPathExists=/etc/krb5.keytab
X-Restart-Triggers=/nix/store/5pgzyknq6bf809003kc5v0qcxqz7gzlg-nfs.conf

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/x36zk6cx0xi71593vkk4wski2vbg3sln-glibc-locales-2.25-49/lib/locale/locale-archive"
Environment="PATH=/nix/store/v3mhywkcj5vycgclmf2j8zlpbayvxndk-coreutils-8.28/bin:/nix/store/simjpbiksmvvg2xa25v65g5hk2sr014n-findutils-4.6.0/bin:/nix/store/dlk67w96zmbh4gxi72vkxdh4pm8xdb7j-gnugrep-3.1/bin:/nix/s
Environment="TZDIR=/nix/store/ghziaza6fy9x74b9pnlc4zv8bc4cy8p2-tzdata-2016j/share/zoneinfo"




eqyiel@ayanami ~ % systemctl status rpc-gssd
● rpc-gssd.service - RPC security service for NFS client and server
   Loaded: loaded (/nix/store/i50nrgfy858ni0lnmr2my8hfi44ybhp0-nfs-utils-2.1.1/etc/systemd/system/rpc-gssd.service; enabled; vendor preset: enabled)
  Drop-In: /nix/store/5k85as002j1bbjb74lxvlixqr9mhbqsc-system-units/rpc-gssd.service.d
           └─overrides.conf
   Active: active (running) since Fri 2017-09-22 09:28:05 ACST; 6min ago
  Process: 744 ExecStart=/nix/store/i50nrgfy858ni0lnmr2my8hfi44ybhp0-nfs-utils-2.1.1/bin/rpc.gssd (code=exited, status=0/SUCCESS)
 Main PID: 750 (rpc.gssd)
    Tasks: 1 (limit: 4915)
   CGroup: /system.slice/rpc-gssd.service
           └─750 /nix/store/i50nrgfy858ni0lnmr2my8hfi44ybhp0-nfs-utils-2.1.1/bin/rpc.gssd

Sep 22 09:28:05 ayanami.maher.fyi systemd[1]: Starting RPC security service for NFS client and server...
Sep 22 09:28:05 ayanami.maher.fyi systemd[1]: Started RPC security service for NFS client and server.
```

If you have no other concerns, I would say that this ready to merge.  Thank you for your help!
