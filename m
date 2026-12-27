From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyproject-fmt: init at 2.30.6
Date: Sun, 27 Dec 2026 16:00:25 +0000
Message-ID: <572204.rc5067178467@nixpkgs.nixlore.dev>
In-Reply-To: <572204.patch.10dbecef745c@nixpkgs.nixlore.dev>
References: <572204@nixpkgs.nixlore.dev> <572204.patch.10dbecef745c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572204#discussion_r5067178467
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227160025.GF_bSyNuyklxItffeI24wfOjGv_R5VIVMaOPVszqX7A@z>

> diff --git a/pkgs/by-name/py/pyproject-fmt/package.nix b/pkgs/by-name/py/pyproject-fmt/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  # patch in import from vendored toml-fmt-common
> +  postPatch = ''
> +    cd pyproject-fmt
> +    substituteInPlace src/pyproject_fmt/__main__.py src/pyproject_fmt/_lib.pyi \
> +      --replace-fail \
> +        "from toml_fmt_common import" \
> +        "from pyproject_fmt._vendor.toml_fmt_common import"
> +  '';

```suggestion
    substituteInPlace \
      pyproject-fmt/src/pyproject_fmt/__main__.py \
      pyproject-fmt/src/pyproject_fmt/_lib.pyi \
      --replace-fail \
        "from toml_fmt_common import" \
        "from pyproject_fmt._vendor.toml_fmt_common import"
  '';
```
