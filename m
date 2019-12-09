From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slim: reintroduce
Date: Mon, 09 Dec 2019 23:19:20 +0000
Message-ID: <75389.rc355739032@nixpkgs.nixlore.dev>
In-Reply-To: <75389.patch.60c8c366989c@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev> <75389.patch.60c8c366989c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389#discussion_r355739032
X-GitHub-Login: jtojnar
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

Aargh, why does not the build script use [`GNUInstallDirs`](https://cmake.org/cmake/help/v3.16/module/GNUInstallDirs.html) CMake module?
