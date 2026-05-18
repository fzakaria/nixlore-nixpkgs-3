From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Mon, 18 May 2026 21:46:30 +0000
Message-ID: <513841.rc3262393315@nixpkgs.nixlore.dev>
In-Reply-To: <513841.patch.cdd4c5241eae@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.patch.cdd4c5241eae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3262393315
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260518214630.yIv6Nazr6Befc-ptz7b0cEwYltzZe1qXXXEy2RgpO5w@z>

> diff --git a/pkgs/by-name/xr/xrt/package.nix b/pkgs/by-name/xr/xrt/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    "-DXRT_NATIVE_BUILD=yes"
> +    "-DXRT_SKIP_SUBMODULE_UPDATE=yes"
> +  ];
> +
> +  preBuild = ''
> +    # Fix hardcoded /usr/src path for driver installation
> +    find . -name cmake_install.cmake -exec sed -i 's|/usr/src|'"$out"'/src|g' {} \; || true
> +  '';

This sounds like it should be a `.patch`.
