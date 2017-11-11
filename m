From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.16 -> 1.5.17, fix
Date: Sat, 11 Nov 2017 08:50:18 +0000
Message-ID: <31094.rc150379093@nixpkgs.nixlore.dev>
In-Reply-To: <31094.rc150377537@nixpkgs.nixlore.dev>
References: <31094@nixpkgs.nixlore.dev> <31094.rc150377537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31094#discussion_r150379093
X-GitHub-Login: lukateras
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

Well, I think we could filter out only those packages that have `site-packages/` at script runtime, and build environment with only those. That might require forking, or changing `buildEnv` Perl script, but doable. Is it a viable option?
