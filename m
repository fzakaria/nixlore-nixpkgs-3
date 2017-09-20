From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfs: allow setting the path to krb5.keytab
Date: Wed, 20 Sep 2017 01:28:53 +0000
Message-ID: <29581.rc139857193@nixpkgs.nixlore.dev>
In-Reply-To: <29581.patch.98a2316166cb@nixpkgs.nixlore.dev>
References: <29581@nixpkgs.nixlore.dev> <29581.patch.98a2316166cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29581#discussion_r139857193
X-GitHub-Login: Mic92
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

it is also possible to just override default values in the service in module itself, example:

```
# the first empty string will reset ConditionsExists, so it can be assigned a new value
systemd.services.rpc-gssd.unitConfig.ConditionExists = [ "" 
 "/etc/krb5.keytab"
];
```

That way recompilation is not necessary. This is untested and only based on past experience. Let me know, if it does not work.
