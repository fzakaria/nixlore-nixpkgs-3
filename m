From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level, stdenv: Make `system` and `stdenv.system` describe the hostPlatform
Date: Wed, 12 Feb 2020 17:30:58 +0000
Message-ID: <46148.rc378402981@nixpkgs.nixlore.dev>
In-Reply-To: <46148.rc378012465@nixpkgs.nixlore.dev>
References: <46148@nixpkgs.nixlore.dev> <46148.rc378012465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46148#discussion_r378402981
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -127,6 +127,9 @@ let
>          "`stdenv.isArm` is deprecated after 18.03. Please use `stdenv.isAarch32` instead"
>          hostPlatform.isAarch32;
>  
> +      # The derivation's `system` is `buildPlatform.system`.
> +      inherit (buildPlatform) system;

On master, the first assignment is: https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/default.nix#L88 and the second is: https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/default.nix#L142
