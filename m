From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyproject-fmt: init at 2.30.6
Date: Sat, 14 Nov 2026 01:02:31 +0000
Message-ID: <572204.rc4570418705@nixpkgs.nixlore.dev>
In-Reply-To: <572204.patch.fa031e4ddb98@nixpkgs.nixlore.dev>
References: <572204@nixpkgs.nixlore.dev> <572204.patch.fa031e4ddb98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572204#discussion_r4570418705
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114010231.H4-rcyehtJrpxYzKcjJRUtYigN2ggiQ4eBJBki_UPYM@z>

> diff --git a/pkgs/by-name/py/pyproject-fmt/package.nix b/pkgs/by-name/py/pyproject-fmt/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    hash = "sha256-BHUudUusEdS4Tg2rCWc2ZsvnwCABRMtJ9+7iN/TipMw=";
> +  };
> +
> +  # patch in import from vendored toml-fmt-common
> +  postPatch = ''
> +    cd pyproject-fmt
> +    substituteInPlace src/pyproject_fmt/__main__.py src/pyproject_fmt/_lib.pyi \
> +      --replace-fail "from toml_fmt_common import" "from pyproject_fmt._vendor.toml_fmt_common import"

```suggestion
    substituteInPlace src/pyproject_fmt/__main__.py src/pyproject_fmt/_lib.pyi \
      --replace-fail \
        "from toml_fmt_common import" \
        "from pyproject_fmt._vendor.toml_fmt_common import"
```
