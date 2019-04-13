From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook: fix Darwin support
Date: Sat, 13 Apr 2019 16:40:09 +0000
Message-ID: <59385.rc275124328@nixpkgs.nixlore.dev>
In-Reply-To: <59385.patch.87efda8992a8@nixpkgs.nixlore.dev>
References: <59385@nixpkgs.nixlore.dev> <59385.patch.87efda8992a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59385#discussion_r275124328
X-GitHub-Login: matthewbauer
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

I think darwin.cf-private does this for you
