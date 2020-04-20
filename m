From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ldc: 1.17.0 -> 1.20.1
Date: Mon, 20 Apr 2020 08:03:34 +0000
Message-ID: <85488.rc411174790@nixpkgs.nixlore.dev>
In-Reply-To: <85488.rc410702462@nixpkgs.nixlore.dev>
References: <85488@nixpkgs.nixlore.dev> <85488.rc410702462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85488#discussion_r411174790
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4554,6 +4554,7 @@ in
>  
>    lalezar-fonts = callPackage ../data/fonts/lalezar-fonts { };
>  
> +  ldcBootstrap = callPackage ../development/compilers/ldc/bootstrap.nix { };

@veprbl I see, @lionello already solved it by using callPackage as the default parameter like this -> ldcBootstrap ? callPackage ./bootstrap.nix { }
