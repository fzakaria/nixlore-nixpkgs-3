From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slim: reintroduce
Date: Wed, 11 Dec 2019 05:30:59 +0000
Message-ID: <75389.rc356409467@nixpkgs.nixlore.dev>
In-Reply-To: <75389.rc355739032@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev> <75389.rc355739032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389#discussion_r356409467
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/slim/default.nix b/pkgs/applications/display-managers/slim/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    # Allow the paths of the configuration file and theme directory to
> +    # be set at runtime.
> +    ./runtime-paths.patch
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace /lib $out/lib

The patch is ugly too. The build system should work in a really native way if it's literally a "For NixOS" package. `GNUInstallDirs` would be the way to go for that.
(though, not very fond of CMake)
