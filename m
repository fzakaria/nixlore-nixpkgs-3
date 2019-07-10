From: "kindaro" <kindaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot invoke gccN in nix-shell, where N = 5, 6, 8.
Date: Wed, 10 Jul 2019 03:19:51 +0000
Message-ID: <64557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64557
X-GitHub-Login: kindaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've been [told](https://github.com/NixOS/nixpkgs/issues/64530) that I should use `nix-shell` when I want to do programming, so that all the libraries are visible and could be linked. I also [discovered][1] that I can use "hidden" versions of some packages, such as `gcc`. Unfortunately, I notice that whatever `gccN` I pick, the `gcc` executable available is always the same, `7.4.0`.

[1]: https://unix.stackexchange.com/q/529065

### Steps to reproduce

    % nix-shell --packages gcc5 --command 'sh -c "command -v gcc"'
    /nix/store/gzx96ys6wczvafmg3p57s9zc6q4xpkzz-gcc-wrapper-7.4.0/bin/gcc
    % nix-shell --packages gcc6 --command 'sh -c "command -v gcc"'
    /nix/store/gzx96ys6wczvafmg3p57s9zc6q4xpkzz-gcc-wrapper-7.4.0/bin/gcc
    % nix-shell --packages gcc7 --command 'sh -c "command -v gcc"'
    /nix/store/gzx96ys6wczvafmg3p57s9zc6q4xpkzz-gcc-wrapper-7.4.0/bin/gcc
    % nix-shell --packages gcc8 --command 'sh -c "command -v gcc"'
    /nix/store/gzx96ys6wczvafmg3p57s9zc6q4xpkzz-gcc-wrapper-7.4.0/bin/gcc
    % nix-shell --packages hello --command 'sh -c "command -v gcc"'
    /nix/store/gzx96ys6wczvafmg3p57s9zc6q4xpkzz-gcc-wrapper-7.4.0/bin/gcc

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.16-arch1-1-ARCH, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(kindaro): `"nixpkgs-19.09pre184803.d567c486ca5"`
 - nixpkgs: `/home/kindaro/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64557
