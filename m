From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: Add oneOf, extension of either to a list of types
Date: Fri, 09 Aug 2019 07:34:04 +0000
Message-ID: <65728.rc312360193@nixpkgs.nixlore.dev>
In-Reply-To: <65728.patch.88bb9fa4037c@nixpkgs.nixlore.dev>
References: <65728@nixpkgs.nixlore.dev> <65728.patch.88bb9fa4037c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65728#discussion_r312360193
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-unit-options.nix b/nixos/modules/system/boot/systemd-unit-options.nix
> @@ -226,7 +226,7 @@ in rec {
>  
>      environment = mkOption {
>        default = {};
> -      type = with types; attrsOf (nullOr (either str (either path package)));
> +      type = with types; attrsOf (nullOr (oneOf [ str path package ]));

see https://github.com/NixOS/nixpkgs/pull/65728/files#r312359971
