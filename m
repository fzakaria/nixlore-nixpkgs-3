From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cozette: Init at 1.5.1
Date: Mon, 24 Feb 2020 19:40:50 +0000
Message-ID: <80913.rc383473481@nixpkgs.nixlore.dev>
In-Reply-To: <80913.patch.bad546f87294@nixpkgs.nixlore.dev>
References: <80913@nixpkgs.nixlore.dev> <80913.patch.bad546f87294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80913#discussion_r383473481
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/cozette/default.nix b/pkgs/data/fonts/cozette/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [ mkfontscale ];
> +
> +  sourceRoot = "./";
> +
> +  unpackCmd = ''
> +    otName=$(basename $(stripHash $curSrc))

The `basename` is redundant, also the variable must be quoted.
```suggestion
    otName=$(stripHash "$curSrc")
```
