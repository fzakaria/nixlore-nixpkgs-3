From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: apply a patch to fix common gold linker problem
Date: Sun, 23 Jul 2017 15:26:57 +0000
Message-ID: <27584.rc128922421@nixpkgs.nixlore.dev>
In-Reply-To: <27584.patch.1715844d58db@nixpkgs.nixlore.dev>
References: <27584@nixpkgs.nixlore.dev> <27584.patch.1715844d58db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27584#discussion_r128922421
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.0.2.nix b/pkgs/development/compilers/ghc/8.0.2.nix
> @@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
>      sha256 = "1c8qc4fhkycynk4g1f9hvk53dj6a1vvqi6bklqznns6hw59m8qhi";
>    };
>  
> -  patches = []
> +  patches = [ ./ghc-gold-liner.patch ]

Should this be `gold-linker` or is this a clever pun?
