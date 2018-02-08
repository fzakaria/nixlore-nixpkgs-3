From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Thu, 08 Feb 2018 22:42:18 +0000
Message-ID: <34645.rc167090691@nixpkgs.nixlore.dev>
In-Reply-To: <34645@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r167090691
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -63,6 +63,18 @@ rec {
>      platform = platforms.fuloong2f_n32;
>    };
>  
> +  muslpi = (removeAttrs raspberryPi [ "libc" ]) // {

Err I meant literally remove `libc` from `raspberryPi` above. It should be inferred just fine!
