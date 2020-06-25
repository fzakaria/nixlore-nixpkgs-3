From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: init at 2020.Q2.5
Date: Thu, 25 Jun 2020 11:56:57 +0000
Message-ID: <82305.rc445503493@nixpkgs.nixlore.dev>
In-Reply-To: <82305.rc445484263@nixpkgs.nixlore.dev>
References: <82305@nixpkgs.nixlore.dev> <82305.rc445484263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82305#discussion_r445503493
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/amdvlk/default.nix b/pkgs/development/libraries/amdvlk/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    xorg.libXft
> +    xorg.libxshmfence
> +    zlib
> +  ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja

Thank you for the review!
`ninja` is picked up by CMake automatically and for a project of this size (I’m looking at you llvm), ninja should be considerably faster than make.

I fixed all the other things you noticed.
