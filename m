From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnnl: init at 1.1.2
Date: Sat, 11 Jan 2020 20:34:59 +0000
Message-ID: <74893.rc365540807@nixpkgs.nixlore.dev>
In-Reply-To: <74893.patch.c70302da7080@nixpkgs.nixlore.dev>
References: <74893@nixpkgs.nixlore.dev> <74893.patch.c70302da7080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74893#discussion_r365540807
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dnnl/default.nix b/pkgs/development/libraries/dnnl/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  checkInputs = [ autoPatchelfHook ];
> +
> +  # The test executables aren't able to find libmkldnn.so through
> +  # LD_LIBRARY_PATH, so patch them.
> +  doCheck = true;
> +  preCheck = ''
> +    addAutoPatchelfSearchPath $PWD/src
> +    autoPatchelf tests examples

I think something like:
```
  export LD_LIBRARY_PATH=$PWD/src/build
```
would be more appropriate and drop the autopatchelf

generally autopatchelf is to help with precompilied binaries, not test binaries
