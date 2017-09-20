From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfs: allow setting the path to krb5.keytab
Date: Wed, 20 Sep 2017 10:48:48 +0000
Message-ID: <29581.rc139935560@nixpkgs.nixlore.dev>
In-Reply-To: <29581.rc139857193@nixpkgs.nixlore.dev>
References: <29581@nixpkgs.nixlore.dev> <29581.rc139857193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29581#discussion_r139935560
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nfs-utils/default.nix b/pkgs/os-specific/linux/nfs-utils/default.nix
> @@ -64,6 +65,13 @@ in stdenv.mkDerivation rec {
> [...]
>          $out/etc/systemd/system/*
> +
> +      # Fix path to keytab, the existence of which is used to determine whether
> +      # or not rpc-gssd.service and auth-rpcgss-module.service should be
> +      # started.
> +      sed -i -E "s,($out)?/etc/krb5.keytab,${keytabPath},g" \
> +        $out/etc/systemd/system/rpc-gssd.service \
> +        $out/etc/systemd/system/auth-rpcgss-module.service \

I would much prefer to configure it this way if it were possible though.
