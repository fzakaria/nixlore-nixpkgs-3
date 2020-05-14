From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Thu, 14 May 2020 03:46:56 +0000
Message-ID: <86376.rc424854588@nixpkgs.nixlore.dev>
In-Reply-To: <86376.rc423482586@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.rc423482586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r424854588
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tinygo/default.nix b/pkgs/development/compilers/tinygo/default.nix
> @@ -11,8 +11,13 @@ buildGoModule rec {
>      rev = "v${version}";
>      sha256 = "0x59j56y704m2hfkg78illgw9f6czrx265x887jfd989lnxphyqa";
>    };
> + 
> +  patches = fetchurl{
> +    url = "https://raw.githubusercontent.com/c00w/patches/0437bd4a0155d2f9178b72200c4f204188a4e30e/tinygo.patch";

Flipped this to being generated in the vendor download.
