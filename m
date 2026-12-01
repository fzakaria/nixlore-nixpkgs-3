From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Tue, 01 Dec 2026 12:12:02 +0000
Message-ID: <513841.rc4753890759@nixpkgs.nixlore.dev>
In-Reply-To: <513841.rc3708075498@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.rc3708075498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r4753890759
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201121202.rpNuikvyxP7IkOQb41O3n_pqaufDRm2My7_rpn5Qxws@z>

> diff --git a/pkgs/by-name/xr/xrt/package.nix b/pkgs/by-name/xr/xrt/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +  postInstall =
> +    # Fix double slash in pkgconfig files
> +    ''
> +      find $out -name "*.pc" -exec sed -i 's|//nix|/nix|g' {} \;
> +    ''
> +    # Fix nested installation paths
> +    # XRT cmake installs to $out/$out/... so we need to flatten

Done, the `postInstall` is gone. The install paths are now fixed before the build.
