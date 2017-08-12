From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] enable hydra jobs for packages x86_64-linux does not support
Date: Sat, 12 Aug 2017 06:18:24 +0000
Message-ID: <28174.rc132810749@nixpkgs.nixlore.dev>
In-Reply-To: <28174.patch.3e9f76774ab0@nixpkgs.nixlore.dev>
References: <28174@nixpkgs.nixlore.dev> <28174.patch.3e9f76774ab0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28174#discussion_r132810749
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -40,6 +40,8 @@ let
>  
>    allowBroken = config.allowBroken or false || builtins.getEnv "NIXPKGS_ALLOW_BROKEN" == "1";
>  
> +  allowUnsupportedSystem = allowBroken || config.allowUnsupportedSystem or false;

nitpick: `allowBroken` in my opinion should be kept out of here and be explicitly added in line 182 because brokenness and whether a system is supported are two different things.
