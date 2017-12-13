From: "mat8913" <mat8913@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell package doesn't install properly if it has internal libraries
Date: Wed, 13 Dec 2017 12:26:26 +0000
Message-ID: <32631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32631
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/afe9649210cace6d3ee9046684d4ea27dc4fd15d/pkgs/development/haskell-modules/generic-builder.nix#L320

results in:

    /nix/store/j4rqdjgf0im2dv7gycg80hplnjrnawxx-gnused-4.4/bin/sed: read error on /nix/store/wfysws2razwl13n2izzsi28w5qd7n41s-package-with-internal-lib-0.1.0.0/lib/ghc-8.2.1/package.conf.d/package-with-internal-lib-0.1.0.0.conf: Is a directory

Attempting to use the package
https://github.com/NixOS/nixpkgs/blob/afe9649210cace6d3ee9046684d4ea27dc4fd15d/pkgs/development/haskell-modules/generic-builder.nix#L228

results in:

    cp: missing destination file operand after '/tmp/nix-build-test-user-0.1.0.0.drv-0/package.conf.d/'
    Try 'cp --help' for more information.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32631
