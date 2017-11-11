From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.16 -> 1.5.17, fix
Date: Sat, 11 Nov 2017 08:56:31 +0000
Message-ID: <31094.rc150379291@nixpkgs.nixlore.dev>
In-Reply-To: <31094.rc150377537@nixpkgs.nixlore.dev>
References: <31094@nixpkgs.nixlore.dev> <31094.rc150377537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31094#discussion_r150379291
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

Not really. You have to track which Python packages belong together. E.g., imagine you have a new Python env that has in it a program that requires another Python env. You need to be able to distinguish those two. This is mostly an issue when you include in your env an application written in Python. There you may want to hide the `site-packages` of the application.
