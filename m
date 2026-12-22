From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tangled-knot, tangled-bobbin: init at 1.21.0, tangled-spindle: init at 1.20.2, nixos/tangled-knot, nixos/tangled-bobbin, nixos/tangled-spindle: init module
Date: Tue, 22 Dec 2026 09:06:32 +0000
Message-ID: <605737.rc5014477992@nixpkgs.nixlore.dev>
In-Reply-To: <605737.patch.d8f57e987004@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev> <605737.patch.d8f57e987004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#discussion_r5014477992
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222090632.1COxmmv-mce7hqm4DUhStxsEa1-FYnr05ErxssBGCzM@z>

> diff --git a/pkgs/by-name/ta/tangled-knot/package.nix b/pkgs/by-name/ta/tangled-knot/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  buildInputs = [
> +    aws-lc
> +    zstd
> +    rust-jemalloc-sys
> +    sqlite
> +  ];
> +
> +  cargoTestFlags = finalAttrs.cargoBuildFlags;

```suggestion
  cargoTestFlags = finalAttrs.cargoBuildFlags ++ lib.optionals stdenv.hostPlatform.isLinux [ "--package=knot-*" ];
```

To run all knot crate tests. Some of them are specifically tailored to Linux by upstream (with direct access to `/proc/self/` in multiple places) without being cfg guarded, so until that situation changes I'd prefer not having to chase down what works on other platforms and what does not, hence the optionals.
