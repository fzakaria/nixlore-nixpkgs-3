From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyproject-fmt: init at 2.30.6
Date: Sat, 14 Nov 2026 00:59:08 +0000
Message-ID: <572204.rc4570403221@nixpkgs.nixlore.dev>
In-Reply-To: <572204.patch.fa031e4ddb98@nixpkgs.nixlore.dev>
References: <572204@nixpkgs.nixlore.dev> <572204.patch.fa031e4ddb98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572204#discussion_r4570403221
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114005908.aWCCdmygnsOpmPCZhA5GvApR2ttfzgwMlRx0Xsom8F8@z>

> diff --git a/pkgs/by-name/py/pyproject-fmt/package.nix b/pkgs/by-name/py/pyproject-fmt/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +          touch $out
> +        '';
> +  };
> +
> +  meta = {
> +    description = "Format your pyproject.toml file";
> +    homepage = "https://github.com/tox-dev/toml-fmt/tree/main/pyproject-fmt";
> +    changelog = "https://github.com/tox-dev/toml-fmt/releases/tag/pyproject-fmt%2F${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/tox-dev/toml-fmt/releases/tag/${finalAttrs.src.tag}";
```
