From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: Rename `isGNU` to `isHurd` as GNU is a userland
Date: Mon, 22 May 2017 19:50:24 +0000
Message-ID: <25997.rc117830585@nixpkgs.nixlore.dev>
In-Reply-To: <25997.patch.eaa509f33a70@nixpkgs.nixlore.dev>
References: <25997@nixpkgs.nixlore.dev> <25997.patch.eaa509f33a70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25997#discussion_r117830585
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
> @@ -402,13 +402,10 @@ let
> [...]
> -        is64bit isMips isBigEndian;
> +        isDarwin isLinux isSunOS isHurd isCygwin isFreeBSD isOpenBSD
> +        isi686 isx86_64 is64bit isMips isBigEndian;
>        isArm = hostPlatform.isArm32;
>        isAarch64 = hostPlatform.isArm64;
> -      # Other code instead checks for anything using GNU userland,
> -      # e.g. GNU/linux. This refers just to GNU Hurd.
> -      isGNU = system == "i686-gnu";

There might be a few references to this you missed:

- https://github.com/NixOS/nixpkgs/blob/9d5c28d22cf6573da2f75da2b9ec67f351c92f7d/pkgs/development/tools/misc/gdb/default.nix#L20-L22
- https://github.com/NixOS/nixpkgs/blob/9d5c28d22cf6573da2f75da2b9ec67f351c92f7d/pkgs/tools/archivers/zpaq/zpaqd.nix#L12
