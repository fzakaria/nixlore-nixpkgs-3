From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchGoModules: init, add consumer
Date: Wed, 28 Oct 2026 16:51:07 +0000
Message-ID: <578640.rc4403505510@nixpkgs.nixlore.dev>
In-Reply-To: <578640.patch.1f443c7a2d15@nixpkgs.nixlore.dev>
References: <578640@nixpkgs.nixlore.dev> <578640.patch.1f443c7a2d15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578640#discussion_r4403505510
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261028165107.4WiFcsG_nbb2jGCbZYLhYnqQJeQ4i3ykzKWHR8ME-Hs@z>

> diff --git a/pkgs/build-support/go/fetchGoModules.nix b/pkgs/build-support/go/fetchGoModules.nix
> @@ -0,0 +1,156 @@
> [...]
> +    deleteVendor ? false,
> +
> +    # Whether to fetch (go mod download) and proxy the vendor directory.
> +    proxyVendor ? false,
> +
> +    nativeBuildInputs ? [ ],
> +
> +    ...

Many fetchers choose not to use ellipsis to prevent typos for critical/fetcher-specific attributes, while providing `derivationArgs` for additional arguments passing to `stdenv.mkDerivation`.

This is a matter of design choice, and is up to you and the @NixOS/golang maintainers.
