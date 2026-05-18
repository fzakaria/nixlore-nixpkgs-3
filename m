From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Mon, 18 May 2026 21:47:49 +0000
Message-ID: <513841.rc3262399823@nixpkgs.nixlore.dev>
In-Reply-To: <513841.patch.de5b1564c121@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.patch.de5b1564c121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3262399823
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260518214749.NCXysxJ3lqacocLAZY1IU9T2E3qdPiZ3nrSP3v1DFX0@z>

> diff --git a/pkgs/by-name/xr/xrt/xdna.nix b/pkgs/by-name/xr/xrt/xdna.nix
> @@ -0,0 +1,134 @@
> [...]
> +      # Fix hardcoded /bins path
> +      find . -name cmake_install.cmake -exec sed -i \
> +        -e 's|/bins/|'"$out"'/bins/|g' \
> +        {} \;
> +    '';
> +
> +    postInstall = ''
> +      # Flatten nested paths from bins/

```suggestion
    # Flatten nested paths from bins/
    postInstall = ''
```
