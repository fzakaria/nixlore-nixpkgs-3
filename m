From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfs: allow setting the path to krb5.keytab
Date: Wed, 20 Sep 2017 22:55:50 +0000
Message-ID: <29581.rc140113248@nixpkgs.nixlore.dev>
In-Reply-To: <29581.rc139988473@nixpkgs.nixlore.dev>
References: <29581@nixpkgs.nixlore.dev> <29581.rc139988473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29581#discussion_r140113248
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

@Mic92 it's in that gist as well, but here:
```
eqyiel@ayanami ~/git/personal/dotfiles/lib/nixpkgs (git)-[4e5f2a4...] % systemctl cat rpc-gssd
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

# /nix/store/g1p37g8cwy8iw5c31f24dfya1lfqblva-system-units/rpc-gssd.service.d/overrides.conf
[Unit]
ConditionPathExists=/etc/krb5.keytab
X-Restart-Triggers=/nix/store/5pgzyknq6bf809003kc5v0qcxqz7gzlg-nfs.conf

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/x36zk6cx0xi71593vkk4wski2vbg3sln-glibc-locales-2.25-49/lib/locale/locale-archive"
Environment="PATH=/nix/store/v3mhywkcj5vycgclmf2j8zlpbayvxndk-coreutils-8.28/bin:/nix/store/simjpbiksmvvg2xa25v65g5hk2sr014n-findutils-4.6.0/bin:/nix/store/dlk67w96zmbh4gxi72vkxdh4pm8xdb7j-gnugrep-3.1/bin:/nix/s
Environment="TZDIR=/nix/store/ghziaza6fy9x74b9pnlc4zv8bc4cy8p2-tzdata-2016j/share/zoneinfo"
```

The problem I think is that it doesn't replace the existing `ConditionPathExists`, but appends to it.  `man systemd.unit` doesn't say _specifically_ that if you use `ConditionPathExists` mutliple times that the conditions will be AND-ed, but it does say:

> If multiple conditions are specified, the unit will be executed if all of them apply (i.e. a logical AND is applied).
