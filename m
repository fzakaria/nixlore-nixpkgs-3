From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook: fix Darwin support
Date: Sat, 13 Apr 2019 22:59:12 +0000
Message-ID: <59385.rc275135253@nixpkgs.nixlore.dev>
In-Reply-To: <59385.rc275124328@nixpkgs.nixlore.dev>
References: <59385@nixpkgs.nixlore.dev> <59385.rc275124328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59385#discussion_r275135253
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

Looks like `cf-private` is supposed to contain that, but adds a setup hook that stuffs the real Foundation into `NIX_LDFLAGS`.

Given that, I tried actually building the derivation with `cf-private`, and it worked! I can't figure out how to get this to work in `nix-shell`, I guess setup hooks aren't being executed that way? But if it works in the derivation, that's good enough.

I'll update this PR, and also update `watchexec` to match.
