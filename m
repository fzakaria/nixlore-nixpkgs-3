From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ldc: 1.17.0 -> 1.20.1
Date: Sat, 18 Apr 2020 14:08:55 +0000
Message-ID: <85488.rc410702462@nixpkgs.nixlore.dev>
In-Reply-To: <85488.patch.0b23e4e5b7a0@nixpkgs.nixlore.dev>
References: <85488@nixpkgs.nixlore.dev> <85488.patch.0b23e4e5b7a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85488#discussion_r410702462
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

I am not sure if it is good to provide the bootstrap package this way.
It should not be available to the outside because it is not a "nice" package but a hackish one and is only needed for building the real package which provides the same functionality.
I can only imagine a testing scenario where having the bootstrap package available that way but this is highly speculative as I don't have a concrete example.
Even if such an example could be found it's for sure quite rare and can be added by a developer temporarily without polluting the namespace.
