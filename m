From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] More correct form of /etc/hosts
Date: Mon, 31 Jul 2017 12:11:11 +0000
Message-ID: <27105.rc130336033@nixpkgs.nixlore.dev>
In-Reply-To: <27105.patch.635ecd802fd1@nixpkgs.nixlore.dev>
References: <27105@nixpkgs.nixlore.dev> <27105.patch.635ecd802fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27105#discussion_r130336033
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -188,11 +214,23 @@ in
> [...]
> +              userLocalHosts = optionalString
> +                ( builtins.hasAttr "127.0.0.1" cfg.hosts )
> +                ( concatStringsSep " " ( remove "localhost" cfg.hosts."127.0.0.1" ));
> +              userLocalHosts6 = optionalString
> +                ( builtins.hasAttr "::1" cfg.hosts )
> +                ( concatStringsSep " " ( remove "localhost" cfg.hosts."::1" ));
> +              otherHosts = allToString ( removeAttrs cfg.hosts [ "127.0.0.1" "::1" ]);
> +              maybeFQDN = optionalString ( cfg.fqdn != null ) cfg.fqdn;

Wouldn't it make more sense to put the following into `config` instead?

```nix
{
  networking.hosts = {
    "127.0.0.1" = [ "localhost" ];
  } // optionalAttrs cfg.enableIPv6 {
    "::1" = [ "localhost" ];
  };
}
```

That way the value in `environment.etc.hosts.text` can be reduced to:

```nix
let
  mkEntry = ip: hosts: "${ip} ${concatStringsSep " " hosts}";
in ''
  ${concatStringsSep "\n" (mapAttrsToList mkEntry cfg.hosts)}
  ${cfg.extraHosts}
''
```
