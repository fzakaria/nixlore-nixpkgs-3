From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Sun, 19 Apr 2020 12:01:26 +0000
Message-ID: <85542.rc410888624@nixpkgs.nixlore.dev>
In-Reply-To: <85542.patch.c214df698ba9@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev> <85542.patch.c214df698ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#discussion_r410888624
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mrustc/bootstrap.nix b/pkgs/development/compilers/mrustc/bootstrap.nix
> @@ -0,0 +1,133 @@
> [...]
> +
> +  buildPhase = ''
> +    echo minicargo.mk: libs
> +    make -f minicargo.mk PARLEVEL=$NIX_BUILD_CORES LIBS
> +
> +    echo minicargo.mk: deps
> +    mkdir -p output/cargo-build
> +	# minicargo has concurrency issues when running these; let's build them

```suggestion
  	# minicargo has concurrency issues when running these; let's build them
```
