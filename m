From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stanchion: add Darwin support
Date: Sat, 17 Dec 2016 23:55:14 +0000
Message-ID: <21210.rc92931215@nixpkgs.nixlore.dev>
In-Reply-To: <21210.patch.4661689a4961@nixpkgs.nixlore.dev>
References: <21210@nixpkgs.nixlore.dev> <21210.patch.4661689a4961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21210#discussion_r92931215
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10293,7 +10293,9 @@ in
>    };
>  
>    stanchion = callPackage ../servers/nosql/riak-cs/stanchion.nix {
> +    inherit (darwin.apple_sdk.frameworks) Carbon Cocoa;
>      erlang = erlang_basho_R16B02;
> +    pam = lib.optional stdenv.isLinux [ pam ];

This will result in `{ pam = [ <drv> ]; ... }`, you don't have to do anything special for pam because the darwin derivation won't try to use it anymore.
