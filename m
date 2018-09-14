From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: warn if alias is used inside overrides
Date: Fri, 14 Sep 2018 15:28:28 +0000
Message-ID: <46638.rc217752076@nixpkgs.nixlore.dev>
In-Reply-To: <46638.patch.48c81f0d5554@nixpkgs.nixlore.dev>
References: <46638@nixpkgs.nixlore.dev> <46638.patch.48c81f0d5554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46638#discussion_r217752076
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
> @@ -1,449 +1,30 @@
> [...]
> -, Cocoa, CoreFoundation, CoreServices
> -}:
> +{ callPackage, config, lib, stdenv, vimUtils, vim, darwin, llvmPackages }:
>  
>  let
>  
> -  _skim = skim;
> +inherit (vimUtils.override {inherit vim;}) buildVimPluginFrom2Nix;

Do we care about indentation in this file?
