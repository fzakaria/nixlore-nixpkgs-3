From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustpbx: init at 0.5.2-rc
Date: Mon, 14 Dec 2026 09:55:44 +0000
Message-ID: <599123.rc4911115799@nixpkgs.nixlore.dev>
In-Reply-To: <599123.patch.f58a93ef2233@nixpkgs.nixlore.dev>
References: <599123@nixpkgs.nixlore.dev> <599123.patch.f58a93ef2233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599123#discussion_r4911115799
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214095544.vvAsRbo_kK0ad-QLj1QGRUhyOLT5M9M0d8R2WZl1404@z>

> diff --git a/pkgs/by-name/ru/rustpbx/package.nix b/pkgs/by-name/ru/rustpbx/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  doCheck = false;
> +
> +  src = fetchFromGitHub {
> +    owner = "restsend";
> +    repo = "rustpbx";
> +    rev = "d29013bf1b4020bdf320bd90aa00157b80ebbcbe";
> +    hash = "sha256-QBXSgjAddv2SfOdxBD/PEpCbnMUEg+bUT6YTgZiOwHA=";
> +  };

```suggestion
    rev = "68dc67b36f182653266c407511c811b732c8f1aa";
    hash = "sha256-hKlCb/7kmvif9zyufdhftLlnEt012Tfk+hN/T8Nke5s=";
    tag = "${finalAttrs.version}"; # The common `v` prefix is not used in the upstream project.
  };
```

```console
$ nix-shell --packages nix-prefetch-github \
  --run 'nix-prefetch-github restsend rustpbx \
    --rev 0.5.2 \
    --fetch-submodules'
{
    "owner": "restsend",
    "repo": "rustpbx",
    "rev": "68dc67b36f182653266c407511c811b732c8f1aa",
    "hash": "sha256-hKlCb/7kmvif9zyufdhftLlnEt012Tfk+hN/T8Nke5s=",
    "fetchSubmodules": true
}
```
