From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchexec: fix darwin build
Date: Sat, 27 Oct 2018 17:20:16 +0000
Message-ID: <49284.rc228720109@nixpkgs.nixlore.dev>
In-Reply-To: <49284.patch.82365ebe0442@nixpkgs.nixlore.dev>
References: <49284@nixpkgs.nixlore.dev> <49284.patch.82365ebe0442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49284#discussion_r228720109
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/watchexec/default.nix b/pkgs/tools/misc/watchexec/default.nix
> @@ -13,11 +13,19 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoSha256 = "1li84kq9myaw0zwx69y72f3lx01s7i9p8yays4rwvl1ymr614y1l";
>  
> +  buildInputs = stdenv.lib.optionals stdenv.isDarwin [ CoreServices ];
> +
> +  # FIXME: Use impure version of CoreFoundation because of missing symbols.
> +  #   Undefined symbols for architecture x86_64: "_CFURLResourceIsReachable"

@copumpkin seemed to think this was fixed in:

https://bugs.swift.org/plugins/servlet/mobile#issue/SR-3178
