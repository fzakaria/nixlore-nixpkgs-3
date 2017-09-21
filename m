From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfs: allow setting the path to krb5.keytab
Date: Thu, 21 Sep 2017 00:04:06 +0000
Message-ID: <29581.rc140122329@nixpkgs.nixlore.dev>
In-Reply-To: <29581.rc139988473@nixpkgs.nixlore.dev>
References: <29581@nixpkgs.nixlore.dev> <29581.rc139988473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29581#discussion_r140122329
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

My [nixpkgs fork](https://github.com/Mic92/nixpkgs/commit/ae20add94994bc575e21f5800231ba43c748470e)

my output of systemd after switch:

```console
$ systemctl cat rpc-gssd
# /nix/store/xi3w0cb8jrjw6kz136nljd8ayyh7zjyh-nfs-utils-2.1.1/etc/systemd/system/rpc-gssd.service
[Unit]
Description=RPC security service for NFS client and server
DefaultDependencies=no
Conflicts=umount.target
Requires=var-lib-nfs-rpc_pipefs.mount
After=var-lib-nfs-rpc_pipefs.mount
ConditionPathExists=/nix/store/xi3w0cb8jrjw6kz136nljd8ayyh7zjyh-nfs-utils-2.1.1/etc/krb5.keytab
PartOf=nfs-utils.service
[Service]
Type=forking
ExecStart=/nix/store/xi3w0cb8jrjw6kz136nljd8ayyh7zjyh-nfs-utils-2.1.1/bin/rpc.gssd
# /nix/store/l5rpm0alkscccj92rj9iv8s6slgwl7ia-system-units/rpc-gssd.service.d/overrides.conf
[Unit]
ConditionPathExists=
ConditionPathExists=/etc/krb5.keytab
X-Restart-Triggers=/nix/store/csyhyaim2lwn2vc5xyw6snc7dqxxg9wd-nfs.conf
[Service]
Environment="LOCALE_ARCHIVE=/nix/store/58qfin5b5l8izn31fj93rryajzwp1nqy-glibc-locales-2.25-49/lib/locale/locale-archive"
Environment="PATH=/nix/store/magv1gd9rrzlrmv7cgv2nsdpj7pqqd0f-coreutils-8.28/bin:/nix/store/3rv8bjccvg4ml7x4bq59fqwhg554hyh1-findutils-4.6.0/bin:/nix/store/bpvfrxapn3ip7fvr5
Environment="TZDIR=/nix/store/da4y54s50qcnw6wddj4pixlmdah9szxj-tzdata-2016j/share/zoneinfo"
```
