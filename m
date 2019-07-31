From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makemkv: modernize derivation
Date: Wed, 31 Jul 2019 02:20:38 +0000
Message-ID: <65608.rc309015645@nixpkgs.nixlore.dev>
In-Reply-To: <65608.patch.2240ddcf8c49@nixpkgs.nixlore.dev>
References: <65608@nixpkgs.nixlore.dev> <65608.patch.2240ddcf8c49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65608#discussion_r309015645
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/makemkv/default.nix b/pkgs/applications/video/makemkv/default.nix
> @@ -1,34 +1,48 @@
> [...]
> -          + ":" + stdenv.cc.cc + "/lib64";
> +  sourceRoot = "makemkv-oss-${version}";
> +
> +  nativeBuildInputs = [ autoPatchelfHook pkgconfig ];
> +
> +  buildInputs = [openssl qtbase libGLU_combined zlib libav];
> +
> +  installPhase = ''

1. Please do ```runHook preInstall/postInstall```
2. This whole phase can be condensed into 3 ```install``` invocations:

```sh
runHook preInstall

install -Dm555 -t $out/bin           out/makemkv ../makemkv-bin-${version}/bin/amd64/makemkvcon
install -D     -t $out/lib           out/lib{driveio,makemkv,mmbd}.so.*
install -D     -t $out/share/MakeMKV ../makemkv-bin-${version}/src/share/*

runHook postInstall
```

That will create the directory, copy in the bits and set the permissions.
