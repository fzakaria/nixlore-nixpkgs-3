From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: getEnv if the attribute is unset
Date: Mon, 04 Nov 2019 00:42:02 +0000
Message-ID: <72376.rc341883853@nixpkgs.nixlore.dev>
In-Reply-To: <72376.patch.f323288a1312@nixpkgs.nixlore.dev>
References: <72376@nixpkgs.nixlore.dev> <72376.patch.f323288a1312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72376#discussion_r341883853
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/impure.nix b/pkgs/top-level/impure.nix
> @@ -82,7 +90,10 @@ in
>  assert args ? localSystem -> !(args ? system || args ? platform);
>  
>  import ./. (builtins.removeAttrs args [ "system" "platform" ] // {
> -  inherit config overlays crossSystem crossOverlays;
> +  inherit overlays crossSystem crossOverlays;
> +
> +  config = defaultConfig // config;

config can be a function:
https://github.com/NixOS/nixpkgs/blob/71184f8e157672789602d3f28bdd3c8079800687/pkgs/top-level/default.nix#L50-L56
This broke nix-review.
https://github.com/Mic92/nix-review/blob/33c31f06b4e8e74e1b48e8df8cb8083041ec14ea/nix_review/buildenv.py#L40
