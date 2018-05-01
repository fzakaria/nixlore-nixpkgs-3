From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gams: init at 25.02
Date: Tue, 01 May 2018 15:25:51 +0000
Message-ID: <39603.rc185248418@nixpkgs.nixlore.dev>
In-Reply-To: <39603.rc185188493@nixpkgs.nixlore.dev>
References: <39603@nixpkgs.nixlore.dev> <39603.rc185188493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39603#discussion_r185248418
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gams/default.nix b/pkgs/tools/misc/gams/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +        ln -s $out/libjoatdclib64.so $out/bin/libjoatdclib64.so
> +        ln -s $out/libgmdcclib64.so $out/bin/libgmdcclib64.so
> +        ln -s $out/libgdxdclib64.so $out/bin/libgdxdclib64.so
> +        ''
> +        (concatMapStringsSep "\n" (prog: "ln -s $out/${prog} $out/bin/${prog}") binaries)
> +      ];
> +
> +  postFixup = with lib; concatMapStringsSep "\n" (prog: "patchelf --set-interpreter \"$(cat $NIX_CC/nix-support/dynamic-linker)\" $out/${prog}") binaries;

The reason is that it still misses libraries: `gdxWhos.mexa64` needs  more libraries:

```
libmx.so -> not found!
libmex.so -> not found!
libmat.so -> not found!
```

These are apparently included in the matlab compiler runtime: https://stackoverflow.com/questions/15922862/where-to-get-matlab-libraries-libmat-and-libmx
