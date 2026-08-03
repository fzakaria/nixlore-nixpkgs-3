From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Mon, 03 Aug 2026 22:21:16 +0000
Message-ID: <513841.rc3708075498@nixpkgs.nixlore.dev>
In-Reply-To: <513841.patch.de5b1564c121@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.patch.de5b1564c121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3708075498
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260803222116.6nAUO301HeIEWGcGDydduycLLtB-thaYF5i1YcO8hxk@z>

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

Huh can we fix this *before* install?
