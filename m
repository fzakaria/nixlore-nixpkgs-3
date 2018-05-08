From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblapack: 3.4.1 -> 3.8.0
Date: Tue, 08 May 2018 18:52:17 +0000
Message-ID: <40041.rc186831039@nixpkgs.nixlore.dev>
In-Reply-To: <40041.rc186743114@nixpkgs.nixlore.dev>
References: <40041@nixpkgs.nixlore.dev> <40041.rc186743114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40041#discussion_r186831039
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19966,10 +19966,7 @@ with pkgs;
>    # without atlas. Etc.
>    liblapackWithAtlas = callPackage ../development/libraries/science/math/liblapack {};
>    liblapackWithoutAtlas = liblapackWithAtlas.override { atlas = null; };
> -  liblapack_3_5_0WithAtlas = callPackage ../development/libraries/science/math/liblapack/3.5.0.nix {};
> -  liblapack_3_5_0WithoutAtlas = liblapack_3_5_0WithAtlas.override { atlas = null; };
>    liblapack = liblapackWithAtlas;
> -  liblapack_3_5_0 = liblapack_3_5_0WithAtlas;

Ah right somehow I never read that comment. It doesn't really explain *why* it was pinned at 3.4.1 either.

Should I just remove it? I doesn't really provide any value anymore.
