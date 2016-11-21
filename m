From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell/hoogle.nix: make an empty packages list possible
Date: Mon, 21 Nov 2016 20:30:18 +0000
Message-ID: <20619.rc88981298@nixpkgs.nixlore.dev>
In-Reply-To: <20619.patch.b8a69aaba97f@nixpkgs.nixlore.dev>
References: <20619@nixpkgs.nixlore.dev> <20619.patch.b8a69aaba97f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20619#discussion_r88981298
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hoogle.nix b/pkgs/development/haskell-modules/hoogle.nix
> @@ -51,21 +51,19 @@ let
>      else writeText "ghcjs-prologue.txt" ''
>        This index includes documentation for many Haskell modules.
>      '';
> +
> +  docPackages = (lib.closePropagation packages);

I suppose those brackets are no longer necessary.
