From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Tue, 04 Sep 2018 20:31:31 +0000
Message-ID: <45717.rc215056766@nixpkgs.nixlore.dev>
In-Reply-To: <45717.rc215052748@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev> <45717.rc215052748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#discussion_r215056766
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -127,6 +127,11 @@ let
>          "`stdenv.isArm` is deprecated after 18.03. Please use `stdenv.isAarch32` instead"
>          hostPlatform.isAarch32;
>  
> +      system = builtins.trace

Thanks! Fixed in https://github.com/NixOS/nixpkgs/pull/46059
