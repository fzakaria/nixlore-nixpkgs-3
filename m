From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tangled-knot, tangled-bobbin, tangled-spindle: init at 1.20.2
Date: Tue, 22 Dec 2026 09:18:53 +0000
Message-ID: <605737.rc5014620643@nixpkgs.nixlore.dev>
In-Reply-To: <605737.patch.014cf9f39ca2@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev> <605737.patch.014cf9f39ca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#discussion_r5014620643
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222091853.WNp4OxF_uBqaUvhCn-1XFh7nkdW2NaxoLVJ1dc3eVSk@z>

> diff --git a/pkgs/by-name/ta/tangled-knot/package.nix b/pkgs/by-name/ta/tangled-knot/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  cargoTestFlags = finalAttrs.cargoBuildFlags;
> +
> +  nativeCheckInputs = [
> +    cacert
> +    gitMinimal
> +    writableTmpDirAsHomeHook
> +  ];

```suggestion
  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
    git-lfs
    openssh # ssh-keygen
  ];
```

These additional inputs are needed for the knot simulations in the wider test suite.
