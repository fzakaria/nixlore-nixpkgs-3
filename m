From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Mono/fixes
Date: Sat, 10 Mar 2018 23:15:14 +0000
Message-ID: <36711.rc173638006@nixpkgs.nixlore.dev>
In-Reply-To: <36711.rc173636967@nixpkgs.nixlore.dev>
References: <36711@nixpkgs.nixlore.dev> <36711.rc173636967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36711#discussion_r173638006
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6576,18 +6576,16 @@ with pkgs;
>  
>    mlton = callPackage ../development/compilers/mlton { };
>  
> -  mono = mono40;
> +  mono = mono4;
> +
> +  mono4 = mono40;

Sure, via  mono -> mono4 -> mono48 (in stable), and mono5 in master. Just idk what apps can break.  I'd happy to leave  only 4.8 and latest 5.x (but at least 2 apps require exact 4.6
