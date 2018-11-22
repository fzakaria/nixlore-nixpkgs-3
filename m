From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Thu, 22 Nov 2018 18:34:33 +0000
Message-ID: <50835.rc235802203@nixpkgs.nixlore.dev>
In-Reply-To: <50835.patch.79b94624686b@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev> <50835.patch.79b94624686b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#discussion_r235802203
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.11.nix b/pkgs/development/compilers/go/1.11.nix
> @@ -126,62 +137,89 @@ stdenv.mkDerivation rec {
> [...]
> +  preInstall = ''
> +    # Contains the wrong perl shebang when cross compiling,
> +    # since it is not used for anything we can deleted as well.
> +    rm src/regexp/syntax/make_perl_groups.pl
> +  '' + (if (stdenv.buildPlatform != stdenv.hostPlatform) then ''
> +    mv bin/*_*/* bin
> +    rmdir bin/*_*
> +    rm -rf pkg/${GOHOSTOS}_${GOHOSTARCH} pkg/tool/${GOHOSTOS}_${GOHOSTARCH}

@dtzWill is cross compilation for `pkgsCross.musl64` something we aim for?
The go compiler would break in this case because `${GOHOSTOS}_${GOHOSTARCH}` is equal to
`${GOOS}_${GOARCH}`, which means it would delete the go binaries in that case.
