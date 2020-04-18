From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd: 2.085.1 -> 2.091.1
Date: Sat, 18 Apr 2020 14:20:00 +0000
Message-ID: <82694.rc410703900@nixpkgs.nixlore.dev>
In-Reply-To: <82694.r395917806@nixpkgs.nixlore.dev>
References: <82694@nixpkgs.nixlore.dev> <82694.r395917806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82694#discussion_r410703900
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2923,6 +2923,7 @@ in
>  
>    dleyna-server = callPackage ../development/libraries/dleyna-server { };
>  
> +  dmdBootstrap = callPackage ../development/compilers/dmd/bootstrap.nix { };

I am not sure if it is good to provide the bootstrap package this way.
It should not be available to the outside because it is not a "nice" package but a hackish one and is only needed for building the real package which provides the same functionality.
I can only imagine a testing scenario where having the bootstrap package available that way but this is highly speculative as I don't have a concrete example.
Even if such an example could be found it's for sure quite rare and can be added by a developer temporarily without polluting the namespace.
