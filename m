From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Redo: add doc to ghc wrapper
Date: Fri, 17 Jan 2020 19:43:03 +0000
Message-ID: <77523.rc368105541@nixpkgs.nixlore.dev>
In-Reply-To: <77523.patch.780cca72dceb@nixpkgs.nixlore.dev>
References: <77523@nixpkgs.nixlore.dev> <77523.patch.780cca72dceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77523#discussion_r368105541
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -57,6 +57,8 @@ symlinkJoin {
>    # as a dedicated drv attribute, like `compiler-name`
>    name = ghc.name + "-with-packages";
>    paths = paths ++ [ghc];
> +  extraOutputsToInstall = ["doc"];
> +  allowCollisions = true;

Ignoring all file collisions in the ghc-wrapper feels like a hack. I'd rather not do this.
