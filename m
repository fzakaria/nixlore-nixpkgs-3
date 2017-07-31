From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] More correct form of /etc/hosts
Date: Mon, 31 Jul 2017 15:57:47 +0000
Message-ID: <27105.rc130393666@nixpkgs.nixlore.dev>
In-Reply-To: <27105.rc130336033@nixpkgs.nixlore.dev>
References: <27105@nixpkgs.nixlore.dev> <27105.rc130336033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27105#discussion_r130393666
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

Btw. this already should merge as expected:
```sh-session
$ nix-instantiate nixos --eval --strict --arg configuration '{ imports = [ { networking.hosts."127.0.0.1".canonical = "aaa"; } ]; networking.hosts."127.0.0.1".canonical = "bbb"; }' -A config.networking.hosts 
error: The unique option `networking.hosts.127.0.0.1.canonical' is defined multiple times, in `<unknown-file>' and `<unknown-file>'.
(use ‘--show-trace’ to show detailed location information)
$
```
