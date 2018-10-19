From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm: add as temporary alias to proglodyte-wasm
Date: Fri, 19 Oct 2018 10:03:49 +0000
Message-ID: <48444.rc226595548@nixpkgs.nixlore.dev>
In-Reply-To: <48444.rc226566929@nixpkgs.nixlore.dev>
References: <48444@nixpkgs.nixlore.dev> <48444.rc226566929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48444#discussion_r226595548
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -318,6 +318,14 @@ mapAliases ({
> [...]
>  
> +  # added 2018-10-16
> +  # TODO(ekleog): remove after 19.03 branch-off
> +  # TODO(ekleog): add ‘wasm’ alias to ‘ocamlPackages.wasm’ after 19.09
> +  # branch-off
> +  wasm = lib.warn
> +    "‘wasm’ package has been renamed ‘proglodyte-wasm’, and will be dropped in the next release"
> +    proglodyte-wasm;

mhm. Maybe this is only the case for `nixos/modules/rename.nix`
