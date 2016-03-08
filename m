From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bringing up aarch64 target
Date: Tue, 08 Mar 2016 19:18:44 +0000
Message-ID: <13042.c193926890@nixpkgs.nixlore.dev>
In-Reply-To: <13042@nixpkgs.nixlore.dev>
References: <13042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13042#issuecomment-193926890
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for all the info. I managed to build `pr-bootstrap-tools-cross` on x86_64 for aarch64. That said, I did need to apply the following hack: https://github.com/bobvanderlinden/nixpkgs/commit/99e949d912eda47b5cc9937f0bc0ad8bc5690e66
I ran the build using: `nix-build pkgs/stdenv/linux/make-bootstrap-tools-cross.nix -A aarch64 -K`
I'm still unsure why the hack is needed.

First I tried building the original `pr-bootstrap-tools-cross` (https://github.com/dezgeg/nixpkgs/commit/150ccd25e9b4d88292a39d3e527a805699ec5ce4) using `nix-build pkgs/stdenv/linux/make-bootstrap-tools-cross.nix -A aarch64 -K`, it results in:

```
...
checking build system type... checking for stdlib.h... x86_64-pc-linux-gnu
checking host system type... Invalid configuration `aarch64-linux-gnu': machine `aarch64' not recognized
configure: error: /nix/store/avv2bszr13nq7yfbw0434hlxrwlfg9mp-bash-4.3-p42/bin/bash build-aux/config.sub aarch64-linux-gnu failed
yes
checking for string.h... note: keeping build directory ‘/tmp/nix-build-libsigsegv-2.10-aarch64-linux-gnu.drv-1’
builder for ‘/nix/store/a9kz6yh2akjxafb39wpdyx54bmniw9rs-libsigsegv-2.10-aarch64-linux-gnu.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/qp2ib732zz331205f14hj27k3adcy2v3-gawk-4.1.3-aarch64-linux-gnu.drv’: 1 dependencies couldn't be built
note: keeping build directory ‘/tmp/nix-build-gnutar-1.28-aarch64-linux-gnu.drv-1’
note: keeping build directory ‘/tmp/nix-build-binutils-2.26-aarch64-linux-gnu.drv-1’
cannot build derivation ‘/nix/store/m7zvya09jg6pln1pv8ql2bkq10f7n68n-build.drv’: 1 dependencies couldn't be built
note: keeping build directory ‘/tmp/nix-build-gmp-5.1.3-aarch64-linux-gnu.drv-1’
error: build of ‘/nix/store/m7zvya09jg6pln1pv8ql2bkq10f7n68n-build.drv’ failed
```

Then I tried `nix-build pkgs/stdenv/linux/make-bootstrap-tools-cross.nix -A aarch64 --argstr system aarch64-linux -K`, but that results in:

```
...
/nix/store/yr6f787q2frdc15kxxy979yp2ravqpwz-nuke-references.drv
  /nix/store/0v4i74qc03c68fcbfksz0sr7fz80mhx6-build.drv
building path(s) ‘/nix/store/j0v0p2q40741jvmlrbb8vh77n3dcmjc3-bootstrap-tools’
error: a ‘aarch64-linux’ is required to build ‘/nix/store/4j9gyyhncslfk96w0w020l0b8k67q1nr-bootstrap-tools.drv’, but I am a ‘x86_64-linux’
```

What was I doing wrong here?
