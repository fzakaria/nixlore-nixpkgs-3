From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.secretspec: init at 0.22.0
Date: Fri, 25 Dec 2026 20:12:40 +0000
Message-ID: <601349.rc5056932032@nixpkgs.nixlore.dev>
In-Reply-To: <601349.patch.d6b1eb098bf2@nixpkgs.nixlore.dev>
References: <601349@nixpkgs.nixlore.dev> <601349.patch.d6b1eb098bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601349#discussion_r5056932032
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225201240.1y8VXuGEpQJCdUFxK_t2Z3OhQs5eWJ0Y1Mg6fpdjGuk@z>

> diff --git a/pkgs/development/python-modules/secretspec/default.nix b/pkgs/development/python-modules/secretspec/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    owner = "cachix";
> +    repo = "secretspec";
> +    tag = "v${version}";
> +    hash = "sha256-87nFqYWoIu9G5gdzIkH/AsrF/cHDk6O4KG3UvFzduXw=";
> +  };
> +
> +  sourceRoot = "${src.name}/secretspec-py";
> +  cargoRoot = "..";

```suggestion
  buildAndTestSubdir = "secretspec-py"
```
this might work instead. then you could remove `CARGO_TARGET_DIR` as well, and add `cd secretspec-py/tests` to `preCheck`
