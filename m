From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfs: allow setting the path to krb5.keytab
Date: Thu, 21 Sep 2017 00:07:14 +0000
Message-ID: <29581.rc140122702@nixpkgs.nixlore.dev>
In-Reply-To: <29581.rc139988473@nixpkgs.nixlore.dev>
References: <29581@nixpkgs.nixlore.dev> <29581.rc139988473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29581#discussion_r140122702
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

I am not aware of systemd module changes since then.
