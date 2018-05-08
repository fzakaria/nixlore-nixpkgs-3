From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblapack: 3.4.1 -> 3.8.0
Date: Tue, 08 May 2018 14:17:04 +0000
Message-ID: <40041.rc186743114@nixpkgs.nixlore.dev>
In-Reply-To: <40041.patch.ca9ea31ae105@nixpkgs.nixlore.dev>
References: <40041@nixpkgs.nixlore.dev> <40041.patch.ca9ea31ae105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40041#discussion_r186743114
X-GitHub-Login: dtzWill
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

If we're removing these, the comment right above this needs to be updated as well. (since it mentions 3.5.0, etc.)
