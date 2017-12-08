From: "hlandau" <hlandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to cross compile pkgs.gcc
Date: Fri, 08 Dec 2017 05:09:27 +0000
Message-ID: <25212.c350173831@nixpkgs.nixlore.dev>
In-Reply-To: <25212@nixpkgs.nixlore.dev>
References: <25212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25212#issuecomment-350173831
X-GitHub-Login: hlandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 This is still failing. Trying to build `-A pkgs.gcc`:

```
checking attr/xattr.h usability... no
checking attr/xattr.h presence... no
checking for attr/xattr.h... no

FATAL ERROR: attr/xattr.h does not exist.
Install the extended attributes (attr) development package.
Alternatively, run "make install-dev" from the attr source.
builder for ‘/nix/store/b0fk9rjavxi7v24m1p5ljk0901d53ivl-acl-2.2.52-aarch64-linux-gnu.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/lcs4f4xdjhm8jb8czf41r7172pffjx9q-coreutils-8.28-aarch64-linux-gnu.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/7gsd921a1b583lhg6y80svvwlscdh0ww-gmp-6.1.2-aarch64-linux-gnu’, ‘/nix/store/dlbb6hqw1c0qc9pz5ypx7dv7qcr84f4i-gmp-6.1.2-aarch64-linux-gnu-info’, ‘/nix/store/pdk5cn5ipdqdg48hrixrn8lqkr0ly9zz-gmp-6.1.2-aarch64-linux-gnu-dev’
cannot build derivation ‘/nix/store/rw53v088bfmsb8xbdpv6f24vr3ysnyyd-gcc-wrapper-6.4.0-aarch64-linux-gnu-aarch64-linux-gnu.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/rw53v088bfmsb8xbdpv6f24vr3ysnyyd-gcc-wrapper-6.4.0-aarch64-linux-gnu-aarch64-linux-gnu.drv’ failed
```

Looks like the issue is the right includes aren't being included in the environment variables for the `acl` package build environment because the setup scripts don't emit them for buildInputs when crossing; the `acl` package's `nativeBuildInputs` (gettext) are present in the build environment, but not the `buildInputs` (attr).

I used the above cross.nix, and nixpkgs master.
