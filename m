From: "hlandau" <hlandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to cross compile pkgs.gcc
Date: Thu, 25 Jan 2018 03:51:24 +0000
Message-ID: <25212.c360353181@nixpkgs.nixlore.dev>
In-Reply-To: <25212@nixpkgs.nixlore.dev>
References: <25212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25212#issuecomment-360353181
X-GitHub-Login: hlandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 This still doesn't seem to be fixed. With staging, it eventually gets to this point:
```
$ nix-build cross.nix -A pkgs.gcc
these derivations will be built:
  /nix/store/07qrqrr5kx7y8y9i2j9xps3by2n3z3r8-gcc-wrapper-6.4.0-aarch64-linux-gnu-aarch64-linux-gnu.drv
building path(s) ‘/nix/store/9w461vzr3p5hzp7qg5ax0adznsmvq1jx-gcc-wrapper-6.4.0-aarch64-linux-gnu-aarch64-linux-gnu-man’, ‘/nix/store/hxggaky813xwqx933kr6wadmxsak5yk4-gcc-wrapper-6.4.0-aarch64-linux-gnu-aarch64-linux-gnu’
unpacking sources
patching sources
configuring
no configure script, doing nothing
installing
/nix/store/ai9wa11232w5dpws5fbgp3m224w0n2xf-stdenv/setup: line 1224: /nix/store/27cmm567jkagbap1ip7q4kva784w7cb5-coreutils-8.29-aarch64-linux-gnu/bin/mkdir: cannot execute binary file: Exec format error
builder for ‘/nix/store/07qrqrr5kx7y8y9i2j9xps3by2n3z3r8-gcc-wrapper-6.4.0-aarch64-linux-gnu-aarch64-linux-gnu.drv’ failed with exit code 126
error: build of ‘/nix/store/07qrqrr5kx7y8y9i2j9xps3by2n3z3r8-gcc-wrapper-6.4.0-aarch64-linux-gnu-aarch64-linux-gnu.drv’ failed
```

cross.nix:
```
let
  aarch64 = rec {
    config = "aarch64-linux-gnu";
    bigEndian = false;
    arch = "aarch64";
    withTLS = true;
    libc = "glibc";
    platform = nixpkgs.lib.systems.platforms.aarch64-multiplatform;
    inherit (platform) gcc;
    openssl.system = "linux-generic64";
  };

  nixpkgs = import ./default.nix { crossSystem = aarch64; };
in nixpkgs
```
