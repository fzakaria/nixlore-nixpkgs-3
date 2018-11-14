From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add "emulator" function to systems
Date: Wed, 14 Nov 2018 12:22:17 +0000
Message-ID: <50212.rc233424748@nixpkgs.nixlore.dev>
In-Reply-To: <50212.patch.9c8fd412248a@nixpkgs.nixlore.dev>
References: <50212@nixpkgs.nixlore.dev> <50212.patch.9c8fd412248a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50212#discussion_r233424748
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9773,6 +9773,45 @@ with pkgs;
>  
>    libcCross = assert stdenv.targetPlatform != stdenv.buildPlatform; libcCrossChooser stdenv.targetPlatform.libc;
>  
> +  # Similar to exe_wrapper from meson, provides a way to run cross
> +  # built stuff on the local system. Emulators, simulators, and more.
> +  # Note this will give you a path to an executable - not a derivation.
> +  # Don’t rely on using a certain emulator.
> +  exeWrapper = platform:

The expression is large enough to be imported from an external file.
