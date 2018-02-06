From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 06 Feb 2018 13:03:03 +0000
Message-ID: <34645.rc166288280@nixpkgs.nixlore.dev>
In-Reply-To: <34645.rc166188763@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.rc166188763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r166288280
X-GitHub-Login: dtzWill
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

I don't think so! This one is "needed" only because I base it off of "raspberryPi" which explicitly sets libc to glibc; if it didn't I wouldn't need to override it.

AFAIK they're inferred properly by default in all examples in this file.

Which, by the way, is magical :D.
