From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cross build packages in extlinux builder when hostPlafrom differs from buildPlatform
Date: Fri, 31 May 2019 18:23:08 +0000
Message-ID: <62318.rc289502165@nixpkgs.nixlore.dev>
In-Reply-To: <62318.rc289480526@nixpkgs.nixlore.dev>
References: <62318@nixpkgs.nixlore.dev> <62318.rc289480526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62318#discussion_r289502165
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix b/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix
> @@ -8,7 +8,8 @@ let
>  
>    timeoutStr = if blCfg.timeout == null then "-1" else toString blCfg.timeout;
>  
> -  builder = import ./extlinux-conf-builder.nix { pkgs = pkgs.buildPackages; };
> +  builderPkgs = if (pkgs.stdenv.hostPlatform != pkgs.stdenv.buildPlatform) then pkgs else pkgs.buildPackages;
> +  builder = import ./extlinux-conf-builder.nix { pkgs = builderPkgs; };

Oh ok! I see, I was thinking these would be run on the building machine. But it looks like the install bootloader is run on the target machine. That makes sense now that I think about it. I think a few more of these are messed up. These were done by me in this commit:

https://github.com/NixOS/nixpkgs/commit/35af6e36057cafbb30df684326803e9e54bb377e

Could you see if reverting that fixes the issue? I would prefer to reduce the number of if statements we use here.
