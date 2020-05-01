From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: sky: 2.1.7369 -> 2.1.7520
Date: Fri, 01 May 2020 23:52:03 +0000
Message-ID: <85381.c622614333@nixpkgs.nixlore.dev>
In-Reply-To: <85381@nixpkgs.nixlore.dev>
References: <85381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85381#issuecomment-622614333
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reason for the failure to run the binary is that it isn't wrapped with `wrapQtApp`.

Thanks for the hint. If I understand the [NixPkgs manual section on QT](https://nixos.org/nixpkgs/manual/#sec-language-qt) correctly, `wrapQtApp` (in combination with `dontWrapQtApps = true;` should be used when the implicit wrapping by `nativeBuildInputs = [ wrapQtAppsHook ];` cannot be used, and `wrapQtAppsHook` should only be used when one cannot use the `mkDerivation` passed by `libsForQt5.callPackage` (instead of `stdenv.mkDerivation`). So in 2408d190eba26a193e465593544c213082c65b7a I tried to use `mkDerivation` instead of `stdenv.mkDerivation` and to call the package with `libsForQt5.callPackage` instead of `stdenv.mkDerivation`. For that, I had to adapt the names of the executable binaries that are being passed to `patchelf`.

It built and I can even start the application with `sky` ... but ... the application then seems to start itself in an endless loop spawning window after window, until I interrupt it by closing the then-latest window. I guess something is being patched doubly now from `libsForQt5.callPackage` combined with the remnants of what was necessary when `libsForQt5.callPackage` wasn't used. Though, I'm not sure what to remove to fix that.

If I leave out the `--set-rpath $out/lib:${stdenv.cc.cc.lib}/lib${stdenv.lib.optionalString stdenv.is64bit "64"}:${stdenv.lib.makeLibraryPath buildInputs}` for `$out/bin/.sky-wrapped` and `$out/bin/.sky_sender-wrapped`, I get the error message
```
/nix/store/jvnbx8yv5palzapcdj7nk3kshlbikq6w-sky-2.1.7520.1/bin/sky: error while loading shared libraries: libX11.so.6: cannot open shared object file: No such file or directory
```
If I leave out the `--set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker)` parts, I get
```
/nix/store/0ldw6dckchwfjfjpl5mawvv5k59ykqnr-sky-2.1.7520.1/bin/sky: line 10: /nix/store/0ldw6dckchwfjfjpl5mawvv5k59ykqnr-sky-2.1.7520.1/bin/.sky-wrapped: No such file or directory
```
`/nix/store/0ldw6dckchwfjfjpl5mawvv5k59ykqnr-sky-2.1.7520.1/bin/.sky-wrapped` is present and `file` reports it's an `ELF 64-bit LSB shared object, x86-64, version 1 (GNU/Linux), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, BuildID[sha1]=50246c3925f3fdcc0bc2cd87be3c7aae2acaedac, for GNU/Linux 3.2.0, stripped`, so I guess something _it_ tries to open that's missing? (The "interpreter" `/lib64/ld-linux-x86-64.so.2`, probably? That does indeed not exist. Though if that's what's missing, why isn't it named in the error message?)

@peterhoeg Please advise. :see_no_evil:
