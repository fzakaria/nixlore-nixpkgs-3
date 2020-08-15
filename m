From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: propagate makeWrapper arguments
Date: Sat, 15 Aug 2020 09:55:51 +0000
Message-ID: <83321.rc470960845@nixpkgs.nixlore.dev>
In-Reply-To: <83321.patch.af1c62d52aa7@nixpkgs.nixlore.dev>
References: <83321@nixpkgs.nixlore.dev> <83321.patch.af1c62d52aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83321#discussion_r470960845
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
> @@ -22,29 +22,42 @@ let
> [...]
>            unlink "$out/bin"
>        fi
>        mkdir -p "$out/bin"
>  
> -      for path in ${stdenv.lib.concatStringsSep " " paths}; do
> +      # Load propagated wrapper arguments from each
> +      # path in the environment.
> +      makeWrapperArgs=( ${concatStringsSep " " makeWrapperArgs} )

This could be a shell function in a hook so whenever one uses that hook, `makeWrapperArgs` is always populated with all values. This hook would then propagate `make-wrapper.sh` so one can directly do `wrapProgram foo $makeWrapperArgs`.
