From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Wed, 30 Dec 2026 13:20:02 +0000
Message-ID: <596488.rc5098466287@nixpkgs.nixlore.dev>
In-Reply-To: <596488.rc5097843756@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev> <596488.rc5097843756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#discussion_r5098466287
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230132002.1wsewWqww_8GPrMHZ-LoyYK_erpSuQXjxzEiIHIDKxE@z>

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -194,41 +224,59 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (lib.cmakeBool "ENABLE_LTO" false)
> +    # The default detects the build machine's CPU, which fails on macOS
> +    (lib.cmakeFeature "TUNE_CPU" "none")
>    ];
>  
> +  # Only the DLL, without FEXOfflineCompiler and the headers
> +  ninjaFlags = lib.optional isWindows "${dllDir}/all";
> +  installTargets = if isWindows then [ "${dllDir}/install" ] else null;

The `dllDir` logicitself  and (to your question) is that I also don't see the rationale why should we compile `FEXOfflineCompiler` just to dump it.

Wine only needs `libwow64fex.dll` and `libarm64ecfex.dll`, which is 10M in total, and full FEX (aarch64 + arm64ec) is ~23M in total. I made that decision to save time and space from not compiling what we do not need. 

Please let me know if you have a better way doing this

```bash
for t in aarch64 arm64ec; do
  nix build --impure -L -o full-$t --expr "
    with import ./. { };
    pkgsCross.mingw-ucrt-$t.fex.overrideAttrs (old: {
      cmakeFlags = old.cmakeFlags ++ [ \"-DFMT_MODULE=OFF\" ];
      ninjaFlags = [ ];
      installTargets = null;
    })"
  nix build -L -o slim-$t .#pkgsCross.mingw-ucrt-$t.fex
done

du -shL full-aarch64/ slim-aarch64/ full-arm64ec/ slim-arm64ec/
```

Output:
```text
 11M    full-aarch64/
5.0M    slim-aarch64/
 12M    full-arm64ec/
5.6M    slim-arm64ec/
```
