From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irods: init at 4.2.0
Date: Thu, 15 Dec 2016 06:55:24 +0000
Message-ID: <19898.rc92553397@nixpkgs.nixlore.dev>
In-Reply-To: <19898.rc92511134@nixpkgs.nixlore.dev>
References: <19898@nixpkgs.nixlore.dev> <19898.rc92511134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19898#discussion_r92553397
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7937,10 +7945,18 @@ in
> [...]
>        else if crossSystem.libc == "libSystem" then darwin.libiconv
>        else libiconvReal)
> -    else if stdenv.isGlibc then stdenv.cc.libc
> +    else if stdenv.isGlibc then glibcIconv stdenv.cc.libc
>      else if stdenv.isDarwin then darwin.libiconv
>      else libiconvReal;
>  
> +  glibcIconv = libc: let

I think it's an artefact comming from #19919. Shouldn't be here. I'm fixing this...
