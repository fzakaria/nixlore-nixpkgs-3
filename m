From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.16 -> 1.5.17, fix
Date: Sat, 11 Nov 2017 07:42:08 +0000
Message-ID: <31094.rc150377537@nixpkgs.nixlore.dev>
In-Reply-To: <31094@nixpkgs.nixlore.dev>
References: <31094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31094#discussion_r150377537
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

And how are the listed `extraLibs` Python packages now supposed to find their dependencies? This can't go in. 

I don't know if you intended to, but changes like these require a separate pull request as this is a major change.
