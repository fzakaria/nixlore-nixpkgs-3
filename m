From: "JohnMolotov" <JohnMolotov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Tue, 19 May 2026 21:43:45 +0000
Message-ID: <513841.rc3269834839@nixpkgs.nixlore.dev>
In-Reply-To: <513841.rc3262393315@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.rc3262393315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3269834839
X-GitHub-Login: JohnMolotov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260519214345.UX-1h_Ct7x0Oq0CIZzww-IDPGS9giuXv-umQUl_lX9U@z>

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

It could be, but the script works. Is there any particular advantage to a .patch over a simple sed like this?
