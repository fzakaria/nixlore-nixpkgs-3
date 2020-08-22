From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: propagate makeWrapper arguments
Date: Sat, 22 Aug 2020 23:15:37 +0000
Message-ID: <83321.rc475147806@nixpkgs.nixlore.dev>
In-Reply-To: <83321.rc470960845@nixpkgs.nixlore.dev>
References: <83321@nixpkgs.nixlore.dev> <83321.rc470960845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83321#discussion_r475147806
X-GitHub-Login: rnhmjoj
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

Is this good enough? The hook still have to be called manually because python.buildEnv runs `makeWrapper` in before the fixup phase.

Also, since the hook is not really python specific, should I move it somewhere else? Maybe in `pkgs/build-support/setup-hooks`?
