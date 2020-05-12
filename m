From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Tue, 12 May 2020 06:13:39 +0000
Message-ID: <86376.rc423484434@nixpkgs.nixlore.dev>
In-Reply-To: <86376.rc423482586@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.rc423482586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r423484434
X-GitHub-Login: Mic92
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

If you created a dummy main file. Would it be possible to do the same, when downloading the source? This way the correct `vendorSha256` should be calculated directly, no?
