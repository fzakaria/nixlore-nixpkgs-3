From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.testcontainers: 4.15.0 -> 4.16.0
Date: Wed, 23 Dec 2026 21:56:08 +0000
Message-ID: <606631.rc5039086874@nixpkgs.nixlore.dev>
In-Reply-To: <606631.patch.885bec22a473@nixpkgs.nixlore.dev>
References: <606631@nixpkgs.nixlore.dev> <606631.patch.885bec22a473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606631#discussion_r5039086874
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223215608.hSspj6pABGbSoL5P7ZxuvqnCbI2hF5gpQs1df76uyno@z>

> diff --git a/pkgs/development/python-modules/testcontainers/default.nix b/pkgs/development/python-modules/testcontainers/default.nix
> @@ -16,19 +16,28 @@
> [...]
> +      substituteInPlace pyproject.toml \
> +        --replace-fail \
> +          "hatchling>=1.26,<1.32" \
> +          "hatchling"
> +    ''
> +    + ''
> +      echo "${finalAttrs.version}" > VERSION
> +    '';

I don't think we need those comments.
```suggestion
  postPatch = ''
    substituteInPlace pyproject.toml \
      --replace-fail "hatchling>=1.26,<1.32" hatchling

    echo "${finalAttrs.version}" > VERSION
  '';
```
