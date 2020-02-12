From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] top-level, stdenv: Make `system` and `stdenv.system` describe the hostPlatform
Date: Wed, 12 Feb 2020 04:53:51 +0000
Message-ID: <46148.rc378040169@nixpkgs.nixlore.dev>
In-Reply-To: <46148.rc378012465@nixpkgs.nixlore.dev>
References: <46148@nixpkgs.nixlore.dev> <46148.rc378012465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46148#discussion_r378040169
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

Isn't that already done earlier in the file?: https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/default.nix#L88

Based on some quick tests I did, it looks like this the first assignment to `system` (inside the derivation) is what Nix uses to decide the builder. If you remove that but keep the second assignment (in the attrset override outside the derivation), Nix complains that `system` is not set.

Based on your commit message, I thought you were trying to correctly keep the derivation `system` value as `buildPlatform.system`, but make `stdenv.system` evaluate to `hostPlatform.system`. Right now the second assignment just seems redundant.
