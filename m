From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Mon, 07 Dec 2026 15:40:21 +0000
Message-ID: <596488.c7487314523@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-7487314523
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207154021.e9Z4zRtu4pvq3bAd3LzayNWw8ELerN1ZZwYGSew8KSg@z>

Given the direction https://github.com/NixOS/nixpkgs/pull/598316 went, I’m looking at whether the Linux-side of FEX can be built via cross and linked as suggested. That may or may not be useful for the Windows DLLs. Ideally, they both could use the same base derivation with fex-dlls providing the DLLs to users. If you’re also considering that route, I’m happy to hold off.

Either way, my assumption is `fexSupport` in Wine (`base.nix`) would look something like:

```nix
lib.optionalString fexSupport (
  ''
    declare -A jitDlls=(
      [xtajit.dll]=${pkgsCross.mingw-ucrt-aarch64.fex}/lib/wine/aarch64-windows/libwow64fex.dll
      [xtajit64.dll]=${pkgsCross.mingw-ucrt-arm64ec.fex}/lib/wine/aarch64-windows/libarm64ecfex.dll
    )
    for dll in "''${!jitDlls[@]}"; do
      test -e "$out/lib/wine/aarch64-windows/$dll" && rm "$out/lib/wine/aarch64-windows/$dll"
      ln -s "''${jitDlls[$dll]}" "$out/lib/wine/aarch64-windows/$dll"
    done
  ''
)
```

> Short Answer: Yes Long Answer: https://github.com/fractuscontext/wine-darwin-nix/blob/main/pkgs/dxmt_0_81/shaders-from-source.patch

Nice! I was just thinking compile them offline like how pinentry_mac does its `.nib` files, but that also works.
