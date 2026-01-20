From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glide-browser: init
Date: Tue, 20 Jan 2026 14:51:26 +0000
Message-ID: <447604.rc2708695469@nixpkgs.nixlore.dev>
In-Reply-To: <447604.patch.9af986d5defb@nixpkgs.nixlore.dev>
References: <447604@nixpkgs.nixlore.dev> <447604.patch.9af986d5defb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447604#discussion_r2708695469
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260120145126.bjDDhkDARLt3oKwPk1IUiOG06k1G-Mza52XQFElOadA@z>

> diff --git a/pkgs/by-name/gl/glide-browser/package.nix b/pkgs/by-name/gl/glide-browser/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +      pkg-config
> +      pnpm
> +      pnpmConfigHook
> +    ];
> +
> +    pnpmDeps = fetchPnpmDeps {
> +      inherit (finalAttrs) pname version src;
> +      fetcherVersion = 2;

```suggestion
      fetcherVersion = 3;
```

This new `fetcherVersion` improves reproducibility and reduces the deps derivation size by packing all deps into a reproducible tarball. You'll have to update the hash as well.
