From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix NixOS initrd / stage1 cross-compilation
Date: Sat, 13 Apr 2019 16:39:16 +0000
Message-ID: <59398.rc275124305@nixpkgs.nixlore.dev>
In-Reply-To: <59398.patch.c52f50ddb904@nixpkgs.nixlore.dev>
References: <59398@nixpkgs.nixlore.dev> <59398.patch.c52f50ddb904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59398#discussion_r275124305
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -30,55 +30,61 @@ let
>    fileSystems = filter utils.fsNeededForBoot config.system.build.fileSystems;
>  
>    # A utility for enumerating the shared-library dependencies of a program
> -  findLibs = pkgs.writeShellScriptBin "find-libs" ''

I think we could do ```buildPackages.writeShellScriptBin``` here
