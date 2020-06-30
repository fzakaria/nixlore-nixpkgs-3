From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Tue, 30 Jun 2020 02:44:39 +0000
Message-ID: <50891.rc447374997@nixpkgs.nixlore.dev>
In-Reply-To: <50891.patch.90f0ce0d60fb@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev> <50891.patch.90f0ce0d60fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#discussion_r447374997
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinydns.nix b/nixos/modules/services/networking/tinydns.nix
> @@ -1,55 +1,279 @@
> [...]
> +          "10.0.0.1" = {
> +            enable = true;
> +            data = "=host.on.network.b:10.0.0.1";
> +          };
> +        }
> +      '';
> +      default = {};
> +      type = with types; attrsOf (submodule (

I consider this to be pretty dangerous, since it essentially makes attributes in `types` over a very large scope, please consider doing this instead:

```suggestion
      type = types.attrsOf (types.submodule (
```
