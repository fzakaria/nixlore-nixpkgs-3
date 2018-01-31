From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] buildLinux: Add more overrides
Date: Wed, 31 Jan 2018 13:45:10 +0000
Message-ID: <34351.rc165055105@nixpkgs.nixlore.dev>
In-Reply-To: <34351.rc165018197@nixpkgs.nixlore.dev>
References: <34351@nixpkgs.nixlore.dev> <34351.rc165018197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34351#discussion_r165055105
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -151,7 +171,7 @@ let
>          unlink $out/lib/modules/${modDirVersion}/source
>  
>          mkdir -p $dev/lib/modules/${modDirVersion}/build
> -        cp -dpR ../$sourceRoot $dev/lib/modules/${modDirVersion}/source
> +        cp -dpR .. $dev/lib/modules/${modDirVersion}/source

This is a problem I realized while testing with nox-review, I moved the build folder to within source (aka someFolder/source/build) so that it looks more like other packages (cmake-based etc). It used to have this architecture:
someFolder
|--build
|--source
The change just accounts for this folder move.

To sum up, it should be exactly the same as before. my nox-review has been running for a day but it still hasn't met any error so I without further comments I consider the PR ready.
