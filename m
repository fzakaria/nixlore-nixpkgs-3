From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.16 -> 1.5.17, fix
Date: Sat, 11 Nov 2017 08:41:24 +0000
Message-ID: <31094.rc150378808@nixpkgs.nixlore.dev>
In-Reply-To: <31094.rc150377537@nixpkgs.nixlore.dev>
References: <31094@nixpkgs.nixlore.dev> <31094.rc150377537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31094#discussion_r150378808
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
> @@ -8,7 +8,7 @@
>  let
>    recursivePthLoader = import ../../python-modules/recursive-pth-loader/default.nix { stdenv = stdenv; python = python; };
>    env = let
> -    paths = stdenv.lib.closePropagation (extraLibs ++ [ python recursivePthLoader ] ) ;
> +    paths = extraLibs ++ [ python recursivePthLoader ];

We indeed need to get rid of the use of `closePropagation`. The issue we have is that we don't really mark packages providing Python libraries (read: they have `site-packages/`) as such, and we do not use such marking/attribute to determine dependencies. Therefore, a blunt approach is taken by just recursing through all `propagatedBuildInputs`. A possible solution would be https://github.com/NixOS/nixpkgs/pull/30606/files.

Due to how wrappers are created also more than needed remains inside closures.
