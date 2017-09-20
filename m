From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfs: allow setting the path to krb5.keytab
Date: Wed, 20 Sep 2017 20:35:34 +0000
Message-ID: <29581.rc140085466@nixpkgs.nixlore.dev>
In-Reply-To: <29581.rc139988473@nixpkgs.nixlore.dev>
References: <29581@nixpkgs.nixlore.dev> <29581.rc139988473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29581#discussion_r140085466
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

I don't understand what I'm doing wrong here, because it definitely doesn't work for me after fetching this revised PR locally: https://gist.github.com/eqyiel/c77454e9bae4ef518d3fdc4e2aa88be6

What commit is your nixos based off?

I'm running off nixos-unstable of a week or so ago plus a few other unrelated changes:
```
commit 4e5f2a4d160ac0dfdf57644e583b6f34c0ff4a38 (HEAD)
Author: Ruben Maher <r@rkm.id.au>
Date:   Mon Sep 18 19:12:40 2017 +0930

    nfs-utils: set /etc/krb5.keytab as default path for rpc-gssd

    Currently the `rpc-gssd.service` has a `ConditionPathExists` clause that can
    never be met, because it's looking for stateful data inside `/nix/store`.

    `auth-rpcgss-module.service` also only starts if this file exists.

    Fixes NixOS/nixpkgs#29509.

commit 47bb274a1bb41d77af5800babbeea057c125d7df
Author: Ruben Maher <r@rkm.id.au>
Date:   Sat Sep 16 12:45:33 2017 +0930

    network-manager-applet: 1.4.6 -> 1.8.2

    Make `network-manager-applet` version match `network-manager` version.

    Ref: https://github.com/NixOS/nixpkgs/pull/29375#issuecomment-329923662

commit 4886c7b7b52792167b76adb52591df1c12ae35a8
Author: Bastian Köcher <git@kchr.de>
Date:   Thu Sep 14 15:53:39 2017 +0200

    network-manager: 1.6.2 -> 1.8.2

commit 5b91f125aa58fb0243c8e7a5f9f8c06254490f16
Author: Bastian Köcher <git@kchr.de>
Date:   Thu Sep 14 14:32:08 2017 +0200

    mailnag: 1.1.0 -> 1.2.1

commit 49446109035a8e041dcd57759af3226ab9b0337d
Author: Peter Simons <simons@cryp.to>
Date:   Thu Sep 14 14:53:47 2017 +0200

    haskell-cryptol: override happy to older version to fix the build
```
