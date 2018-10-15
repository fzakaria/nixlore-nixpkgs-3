From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm: add as temporary alias to proglodyte-wasm
Date: Mon, 15 Oct 2018 21:39:38 +0000
Message-ID: <48444.rc225325897@nixpkgs.nixlore.dev>
In-Reply-To: <48444@nixpkgs.nixlore.dev>
References: <48444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48444#discussion_r225325897
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7910,6 +7910,11 @@ with pkgs;
>    tcl-8_5 = callPackage ../development/interpreters/tcl/8.5.nix { };
>    tcl-8_6 = callPackage ../development/interpreters/tcl/8.6.nix { };
>  
> +  # TODO(ekleog): remove after 19.03 branch-off
> +  # TODO(ekleog): add ‘wasm’ alias to ‘ocamlPackages.wasm’ after 19.09
> +  # branch-off
> +  wasm = lib.warn "‘wasm’ package has been renamed ‘proglodyte-wasm’"
> +                  proglodyte-wasm;

We have `pkgs/top-level/aliases.nix` for that.
