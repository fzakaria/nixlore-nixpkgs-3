From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook: fix Darwin support
Date: Sat, 13 Apr 2019 22:26:03 +0000
Message-ID: <59385.rc275134543@nixpkgs.nixlore.dev>
In-Reply-To: <59385.rc275124328@nixpkgs.nixlore.dev>
References: <59385@nixpkgs.nixlore.dev> <59385.rc275124328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59385#discussion_r275134543
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook/default.nix b/pkgs/tools/text/mdbook/default.nix
> @@ -15,15 +15,17 @@ rustPlatform.buildRustPackage rec {
>  
>    buildInputs = stdenv.lib.optionals stdenv.isDarwin [ CoreServices ];
>  
> +  # FIXME: Use impure version of CoreFoundation because of missing symbols.
> +  #   Undefined symbols for architecture x86_64: "_CFURLResourceIsReachable"

That's what https://discourse.nixos.org/t/help-with-rust-linker-error-on-darwin-cfurlresourceisreachable/2657 tried to use and it doesn't work there.

I _think_ what's happening there is the CFLAGS references both the cf-private framework which is a symlink to the real one, _and_ the Nix-built framework which is missing the symbols, and the linker picks the Nix-built one as the path to resolve the framework reference too. But I'm just speculating at this point.
