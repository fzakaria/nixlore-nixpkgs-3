From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add preferLocalBuild=true; on derivations for config files and closureInfo
Date: Sun, 18 Nov 2018 15:34:00 +0000
Message-ID: <50504.c439701569@nixpkgs.nixlore.dev>
In-Reply-To: <50504@nixpkgs.nixlore.dev>
References: <50504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50504#issuecomment-439701569
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tried to add `allowSubstitutes=false`. Installer tests fail this way:
```
machine: must succeed: nixos-install < /dev/null >&2
machine# > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > building the configuration in /mnt/etc/nixos/configuration.nix...
warning: unable to download 'https://rt.perl.org/Public/Ticket/Attachment/1502646/807252/0001-Fix-missing-build-dependency-for-pods.patch': Timeout was reached (28); retrying in 342 ms
warning: unable to download 'https://rt.perl.org/Public/Ticket/Attachment/1502646/807252/0001-Fix-missing-build-dependency-for-pods.patch': Timeout was reached (28); retrying in 669 ms
warning: unable to download 'https://rt.perl.org/Public/Ticket/Attachment/1502646/807252/0001-Fix-missing-build-dependency-for-pods.patch': Timeout was reached (28); retrying in 1018 ms
warning: unable to download 'https://rt.perl.org/Public/Ticket/Attachment/1502646/807252/0001-Fix-missing-build-dependency-for-pods.patch': Timeout was reached (28); retrying in 2370 ms
builder for '/nix/store/4x3famhx2zy5q0khadzdj2wsp3glg6n3-0001-Fix-missing-build-dependency-for-pods.patch.drv' failed with exit code 1; last 1 log lines:
machine#   error: unable to download 'https://rt.perl.org/Public/Ticket/Attachment/1502646/807252/0001-Fix-missing-build-dependency-for-pods.patch': Timeout was reached (28)
cannot build derivation '/nix/store/3nnfzfb8a9kw19k28fyznjxl9wd4nmix-perl-5.28.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0d2w8f99r9f1r469b0c4mxm9wykdslwk-bison-3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sgyk07dap5m36zp7960ajnsm42fdqfc1-binutils-2.30.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2gn5waz0i53qyxiiqvlz5x5hbb0285v5-binutils-wrapper-2.30.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bd7bd91gzd4q354ndmmaygfyfd9mq0kf-binutils-wrapper-2.30.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2yvxznr3simh127q5g6kspgna95pwnb9-bootstrap-stage2-gcc-wrapper.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rycm5cr87gxs68c286wghi5ds5krnkfw-bootstrap-stage3-gcc-wrapper.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/06ingf8raac2684mmrpsm2bpvrxbwbpm-bootstrap-stage3-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sj1g4r65ws715ssj88hgqng56vvc08jl-zlib-1.2.11.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3da3gxyccpksnvgichy0crk9s7k8659z-curl-7.61.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mzp034izmcmwjpa3as6iayz7lixbx8v3-certdata2pem.py.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xlik0ggbzgpqk32h8db3z360qb1b8xq0-nss-3.39.tar.gz.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/04yr17rzp7hwlpq0fcsqx7fb8lp2rf95-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vsx64y5bjixbisi9if0z4zqhng14sihv-nixos-system-nixos-19.03.git.428164a.drv': 1 dependencies couldn't be built
[0 built (1 failed), 300 copied (1086.6 MiB)]
error: build of '/nix/store/vsx64y5bjixbisi9if0z4zqhng14sihv-nixos-system-nixos-19.03.git.428164a.drv' failed
machine: exit status 1
machine: output:
error: command `nixos-install < /dev/null >&2' did not succeed (exit code 1)
command `nixos-install < /dev/null >&2' did not succeed (exit code 1)
cleaning up
killing machine (pid 600)
builder for '/nix/store/7mrrmpaj77xd56z10n4ij2l1bx8sbwwa-vm-test-run-installer-simple.drv' failed with exit code 255
error: build of '/nix/store/7mrrmpaj77xd56z10n4ij2l1bx8sbwwa-vm-test-run-installer-simple.drv' failed
```
instead of
```
machine: must succeed: nixos-install < /dev/null >&2
machine# > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > > building the configuration in /mnt/etc/nixos/configuration.nix...
[180 built, 302 copied (1042.1 MiB)]
```
I have no idea what causes this error. Here is the branch if you want to debug it: https://github.com/NixOS/nixpkgs/commit/428164a4d53306982f07961cfe1d697166a80b7f
