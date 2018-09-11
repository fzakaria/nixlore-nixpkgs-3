From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc pkgs: Darwin -> Linux cross compilation
Date: Tue, 11 Sep 2018 21:23:50 +0000
Message-ID: <46534.rc216827674@nixpkgs.nixlore.dev>
In-Reply-To: <46534.rc216771150@nixpkgs.nixlore.dev>
References: <46534@nixpkgs.nixlore.dev> <46534.rc216771150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46534#discussion_r216827674
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -175,6 +191,10 @@ stdenv.mkDerivation ({
>      }
>  
>  
> +  ''
> +  # https://github.com/crosstool-ng/crosstool-ng/issues/591
> +  + lib.optionalString (stdenv.buildPlatform.isDarwin) ''
> +    ulimit -n 2048

I'm also pretty sure a bunch of packages also do this in their build system.
