From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rappel: init at unstable-2019-07-08
Date: Sat, 07 Sep 2019 20:09:41 +0000
Message-ID: <68282.rc321981927@nixpkgs.nixlore.dev>
In-Reply-To: <68282.patch.77783268da5d@nixpkgs.nixlore.dev>
References: <68282@nixpkgs.nixlore.dev> <68282.patch.77783268da5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68282#discussion_r321981927
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/rappel/default.nix b/pkgs/development/misc/rappel/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  buildInputs = [ libedit ];
> +  nativeBuildInputs = [ clang ];
> +
> +  makeFlags = "CC=clang";
> +
> +  installPhase = ''
> +    make
> +    cp -r bin $out/

Because `$out` doesn't already exist at this point, this puts the `rappel` executable into `$out/` instead of `$out/bin/`, which does not give you a working `rappel` in PATH (tested: nix 2.3 on NixOS master).

You can remove `make` (handled in `buildPhase`) and replace this with:

```
  installPhase = ''
    mkdir -p $out/bin
    cp bin/rappel $out/bin/
  '';
```
