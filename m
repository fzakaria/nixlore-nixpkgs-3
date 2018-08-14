From: "ejpcmac" <ejpcmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim_configurable build is broken on macOS
Date: Tue, 14 Aug 2018 12:18:53 +0000
Message-ID: <45025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45025
X-GitHub-Login: ejpcmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `vim_configurable` derivation does not build on OS X 10.11.6:

```
builder for '/nix/store/sgqciz4jgsbvpliigh63gf9sh8varn5f-vim_configurable-8.1.0146.drv' failed with exit code 2; last 10 log lines:
                                 ^
  In file included from os_macosx.m:27:
  In file included from /nix/store/6w9yw7gqbfv5jd7r252k1r40wn3c9qsm-apple-framework-AppKit/Library/Frameworks/AppKit.framework/Headers/AppKit.h:203:
  /nix/store/6w9yw7gqbfv5jd7r252k1r40wn3c9qsm-apple-framework-AppKit/Library/Frameworks/AppKit.framework/Headers/NSPathComponentCell.h:42:27: warning: 'copy' attribute on property 'image' does not match the property inherited from 'NSCell' [-Wproperty-attribute-mismatch]
  @property (copy) NSImage *image;
                            ^
  6 warnings and 11 errors generated.
  make[1]: *** [Makefile:3260: objects/os_macosx.o] Error 1
  make[1]: Leaving directory '/private/tmp/nix-build-vim_configurable-8.1.0146.drv-0/source/src'
  make: *** [Makefile:29: first] Error 2
```

### Steps to reproduce

1. Update `nixkpgs` to `18.09pre149107.3878342ef02`
2. Setup a `darwin-configuration.nix` with `programs.vim.enable = true`
3. Call `darwin-rebuild switch`

## Technical details

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 15.6.0, macOS 10.11.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(JPC): `"darwin"`
 - channels(root): `"nixpkgs-18.09pre149107.3878342ef02"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45025
