From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] portable `argv` construction
Date: Thu, 12 Nov 2026 13:40:52 +0000
Message-ID: <583340.rc4551179513@nixpkgs.nixlore.dev>
In-Reply-To: <583340.patch.35457ce56dfd@nixpkgs.nixlore.dev>
References: <583340@nixpkgs.nixlore.dev> <583340.patch.35457ce56dfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583340#discussion_r4551179513
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112134052._onC0U-6uELC5bIcnFM8M4ubXdE50AGWg6TbCSk972o@z>

> diff --git a/doc/modules/generic.chapter.md b/doc/modules/generic.chapter.md
> @@ -13,4 +13,103 @@ list-id: configuration-variable-list
> [...]
> +    type = lib.types.attrTag (
> +      lib.mapAttrs (
> +        name: module:
> +        lib.mkOption {
> +          description = "Run `wstunnel ${name}`.";
> +          type = lib.types.submodule module;
> +        }
> +      ) (removeAttrs pkgs.wstunnel.commandModules.wstunnel [ "__functor" ])

is there a clean way we could get rid of this `__functor` so we would not need to manually remove it, even for these maybe more niche cases such as `attrTag`?
