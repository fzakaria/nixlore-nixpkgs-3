From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Tue, 30 Jun 2020 03:07:50 +0000
Message-ID: <50891.rc447381223@nixpkgs.nixlore.dev>
In-Reply-To: <50891.patch.90f0ce0d60fb@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev> <50891.patch.90f0ce0d60fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#discussion_r447381223
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinydns.nix b/nixos/modules/services/networking/tinydns.nix
> @@ -1,55 +1,279 @@
> [...]
> +      uid = config.ids.uids.tinydns;
> +      group = "tinydns";
> +      shell = "/run/current-system/sw/bin/bash";
> +      openssh.authorizedKeys.keys = mapAttrsToList (name: cfg: let
> +        # Expects tinydns data on standard input
> +        tinydnsReceive = pkgs.writeScript "tinydns-receive" ''
> +        #!${pkgs.stdenv.shell} -e
> +        cd ${cfg.rootPath}

```suggestion
        cd ${lib.escapeShellArg cfg.rootPath}
```
