From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.servant-client-core: apply patch only to 0.15
Date: Fri, 05 Jul 2019 13:02:40 +0000
Message-ID: <64343.rc300674313@nixpkgs.nixlore.dev>
In-Reply-To: <64343.rc300671833@nixpkgs.nixlore.dev>
References: <64343@nixpkgs.nixlore.dev> <64343.rc300671833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64343#discussion_r300674313
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -492,7 +492,15 @@ self: super: builtins.intersectAttrs super {
> [...]
>  
>    # https://github.com/haskell-servant/servant/pull/1128
> -  servant-client-core = appendPatch super.servant-client-core ./patches/servant-client-core-streamBody.patch;
> +  servant-client-core = let
> +    inherit (pkgs.lib) getVersion versionOlder versionAtLeast;
> +    scc = super.servant-client-core;
> +    v = getVersion scc;
> +  in if versionOlder v "0.16" && versionAtLeast v "0.15" then

Isn't that exactly what this does? `0.15 => v > 0.16`. So basically `~> 0.15`.

EDIT: There are no servant releases `0.15 => v > 0.16` other than `0.15`. I'm simplifying the patch, give me a minute.
