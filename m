From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: build each package single-threaded
Date: Wed, 06 Feb 2019 10:17:42 +0000
Message-ID: <53390.rc254210142@nixpkgs.nixlore.dev>
In-Reply-To: <53390.patch.18a64efbd08d@nixpkgs.nixlore.dev>
References: <53390@nixpkgs.nixlore.dev> <53390.patch.18a64efbd08d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53390#discussion_r254210142
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -187,7 +188,9 @@ let
>      checkPhase = args.checkPhase or ''
>        runHook preCheck
>  
> -      getGoDirs test | xargs -n1 -P $NIX_BUILD_CORES bash -c 'buildGoDir test "$@"' --
> +      for pkg in getGoDirs test; do

```suggestion
      for pkg in $(getGoDirs test); do
```
