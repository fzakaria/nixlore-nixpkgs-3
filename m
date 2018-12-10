From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geckodriver: unstable-2018-02-24 -> 0.22.0
Date: Mon, 10 Dec 2018 15:19:43 +0000
Message-ID: <51725.rc240251665@nixpkgs.nixlore.dev>
In-Reply-To: <51725.patch.1edf950fa2b1@nixpkgs.nixlore.dev>
References: <51725@nixpkgs.nixlore.dev> <51725.patch.1edf950fa2b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51725#discussion_r240251665
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/geckodriver/default.nix b/pkgs/development/tools/geckodriver/default.nix
> @@ -1,24 +1,26 @@
> [...]
> -    sha256 = "1am84a60adw0bb12rlhdqbiwyywhza4qp5sf4f4fmssjl2qcr6nl";
> +    repo = "geckodriver";
> +    rev = "v${version}";
> +    sha256 = "12m95lfqwdxs2m5kjh3yrpm9w2li5m8n3fw46a2nkxyfw6c94l4b";
>    };
>  
> -  sourceRoot = "${src.name}/testing/geckodriver";
> +  buildInputs = stdenv.lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
```
