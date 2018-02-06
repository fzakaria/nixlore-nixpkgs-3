From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 06 Feb 2018 05:10:04 +0000
Message-ID: <34645.rc166188763@nixpkgs.nixlore.dev>
In-Reply-To: <34645.r94226720@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.r94226720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r166188763
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -63,6 +63,20 @@ rec {
>      platform = platforms.fuloong2f_n32;
>    };
>  
> +  muslpi = raspberryPi // {
> +    config = "armv6l-unknown-linux-musleabihf";
> +    libc = "musl";

Are the `libc = ...`s needed? I'd love to remove them everywhere and have inference take care of it; the more minimal these attribute sets are the better!
