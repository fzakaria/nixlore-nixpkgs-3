From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: racket on darwin: gracket does not work
Date: Sat, 24 Feb 2018 08:23:07 +0000
Message-ID: <35452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35452
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After merging #35429, racket builds on darwin, but gracket does not work.


### Steps to reproduce

On darwin, build racket (with #35429 merged). Run gracket.
Expect a window to open.
Receive `ffi-lib: couldn't open "libX11.6.dylib" (dlopen(libX11.6.dylib, 6): image not found)`

I have added `libX11` to `LD_LIBRARY_PATH`, but then I get a malloc error instead: 

```
$ /nix/store/vr1hs8gc0x8kpva8fqdf9cgprr0bxcgw-racket-6.12/bin/gracket
gracket(78064,0x7fffaee643c0) malloc: *** error for object 0x10e44e6e0: pointer being freed was not allocated
*** set a breakpoint in malloc_error_break to debug
Abort trap: 6
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 16.7.0, macOS 10.12.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(clacke): `"nixpkgs-18.03pre129106.28e10850d63"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35452
