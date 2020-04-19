From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ldc: 1.17.0 -> 1.20.1
Date: Sun, 19 Apr 2020 08:54:40 +0000
Message-ID: <85488.rc410855346@nixpkgs.nixlore.dev>
In-Reply-To: <85488.rc410702462@nixpkgs.nixlore.dev>
References: <85488@nixpkgs.nixlore.dev> <85488.rc410702462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85488#discussion_r410855346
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

@veprbl What do you mean?

It could simply be done by calling binary.nix directly from generic.nix like it was done in the previous solution [1].
This way bootstrap.nix and ldcBootstrap in all-packages.nix would not be necessary any more.

[1] https://github.com/NixOS/nixpkgs/blob/19.09/pkgs/development/compilers/ldc/default.nix#L13
