From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obinskit: init at 1.1.1
Date: Tue, 29 Oct 2019 00:20:07 +0000
Message-ID: <71259.rc339848162@nixpkgs.nixlore.dev>
In-Reply-To: <71259.patch.e0ec7b7359ff@nixpkgs.nixlore.dev>
References: <71259@nixpkgs.nixlore.dev> <71259.patch.e0ec7b7359ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71259#discussion_r339848162
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obinskit/default.nix b/pkgs/applications/misc/obinskit/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    #!/usr/bin/env bash
> +
> +    export LD_LIBRARY_PATH="${libxkbcommon}/lib:${xlibs.libXt}/lib:${libudev.lib}/lib:${gcc-unwrapped.lib}/lib"
> +
> +    exec ${electron_3}/bin/electron $out/opt/obinskit/resources/app.asar
> +    EOF
> +
> +    chmod +x $out/bin/obinskit

Using `makeWrapper` will eliminate the need for this entirely.

```
nativeBuildInputs = [
  makeWrapper
];

...

makeWrapper ${electron_3}/bin/electron $out/bin/obinskit \
  --add-flags $out/opt/obinskit/resources/app.asar \
  --prefix LD_LIBRARY_PATH : "${libxkbcommon}/lib:${xlibs.libXt}/lib:${libudev.lib}/lib:${gcc-unwrapped.lib}/lib"
```

also think `gcc-unwrapped` should be `stdenv.cc.cc`. Also `xlibs` is an alias to a new attribute `xorg` so you should use `xorg.libXt`. CI evaluation fails on this pr because of the use of the alias.
