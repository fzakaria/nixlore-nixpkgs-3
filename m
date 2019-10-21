From: "Shou" <Shou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obinskit: init at 1.1.1
Date: Mon, 21 Oct 2019 21:24:06 +0000
Message-ID: <71259.rc337246830@nixpkgs.nixlore.dev>
In-Reply-To: <71259.rc336794812@nixpkgs.nixlore.dev>
References: <71259@nixpkgs.nixlore.dev> <71259.rc336794812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71259#discussion_r337246830
X-GitHub-Login: Shou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obinskit/default.nix b/pkgs/applications/misc/obinskit/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    patchelf \
> +      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +      --set-rpath "$out/lib:${atomEnv.libPath}:${libPath}" \
> +      $out/opt/obinskit/obinskit
> +
> +    wrapProgram $out/opt/obinskit/obinskit \
> +      --prefix LD_LIBRARY_PATH : "${atomEnv.libPath}:${libPath}"
> +  '';

I've just tried  `patchelf`ing to the `postFixup` phase, and `dontPatchELF = true;`, including both, and no luck. It immediately crashes with:

```
Error: libxkbcommon-x11.so.0: cannot open shared object file: No such file or directory
```

That said, I've remembered that I need to use `strace -f` to get all the processes' outputs, and with that, I've found that I only need to add four libraries to `LD_LIBRARY_PATH` that aren't in `DT_NEEDED`:

```fish
    wrapProgram $out/opt/obinskit/obinskit \
      --prefix LD_LIBRARY_PATH : "${libxkbcommon}/lib:${xlibs.libXt}/lib:${libudev.lib}/lib:${gcc-unwrapped.lib}/lib"
```

And more good news, I've made it run with the `electron_3` Nixpkg binary, which greatly reduces package imports and patching.
