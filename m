From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libretro: add higan-sfc core
Date: Sat, 03 Mar 2018 08:14:28 +0000
Message-ID: <36238.rc172010162@nixpkgs.nixlore.dev>
In-Reply-To: <36238.patch.3e4e6b5488b1@nixpkgs.nixlore.dev>
References: <36238@nixpkgs.nixlore.dev> <36238.patch.3e4e6b5488b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36238#discussion_r172010162
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/cores.nix b/pkgs/misc/emulators/retroarch/cores.nix
> @@ -215,6 +215,20 @@ in with stdenv.lib.licenses;
>      license = "Non-commercial";
>    };
>  
> +  higan-sfc = (mkLibRetroCore rec {
> +		core = "higan-sfc";
> +		src = fetchgit {

Unless the repository contains submodules, `fetchFromGitLab` should be used.
