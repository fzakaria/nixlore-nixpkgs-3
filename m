From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix NixOS initrd / stage1 cross-compilation
Date: Sun, 14 Apr 2019 02:29:23 +0000
Message-ID: <59398.rc275138325@nixpkgs.nixlore.dev>
In-Reply-To: <59398.rc275124305@nixpkgs.nixlore.dev>
References: <59398@nixpkgs.nixlore.dev> <59398.rc275124305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59398#discussion_r275138325
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -30,55 +30,61 @@ let
>    fileSystems = filter utils.fsNeededForBoot config.system.build.fileSystems;
>  
>    # A utility for enumerating the shared-library dependencies of a program
> -  findLibs = pkgs.writeShellScriptBin "find-libs" ''

Oh hey, that's a much better solution! :-)
