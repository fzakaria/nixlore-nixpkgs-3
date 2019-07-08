From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kallisto: 0.43.1 -> 0.46.0
Date: Mon, 08 Jul 2019 23:34:55 +0000
Message-ID: <64289.rc301342301@nixpkgs.nixlore.dev>
In-Reply-To: <64289.patch.2aa9b655f487@nixpkgs.nixlore.dev>
References: <64289@nixpkgs.nixlore.dev> <64289.patch.2aa9b655f487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64289#discussion_r301342301
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/kallisto/default.nix b/pkgs/applications/science/biology/kallisto/default.nix
> @@ -1,25 +1,27 @@
> [...]
>  
> -  nativeBuildInputs = [ cmake ];
> -  
> +  nativeBuildInputs = [ autoconf cmake ];
> +
>    buildInputs = [ hdf5 zlib ];
>  
> +  enableParallelBuild = false;

```suggestion
  # Parallel build fails in some cases
  # See: https://github.com/pachterlab/kallisto/issues/160
  enableParallelBuild = false;
```
