From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfs: allow setting the path to krb5.keytab
Date: Wed, 20 Sep 2017 23:51:01 +0000
Message-ID: <29581.rc140120719@nixpkgs.nixlore.dev>
In-Reply-To: <29581.rc139988473@nixpkgs.nixlore.dev>
References: <29581@nixpkgs.nixlore.dev> <29581.rc139988473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29581#discussion_r140120719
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

@Mic92 What commit are you based off?  Is it possible that there have been changes to the systemd module since then?
