From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS tests fail to run locally with unstable Nix
Date: Thu, 16 Feb 2017 14:58:12 +0000
Message-ID: <22868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22868
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With unstable Nix (my gut feeling is that it matters) tests from current master fail to run locally. For example:
```
> nix-build -A tests.misc.x86_64-linux nixos/release.nix
these derivations will be built:
  /nix/store/2db5an2sxixml7ccyvfi58chl2p0lmg5-vm-test-run-misc.drv
building path(s) ‘/nix/store/yqmspfvzyg853c26svbglli8i8nrabmf-vm-test-run-misc’
starting VDE switch for network 1
pty_allocate(nonfatal): posix_openpt(): No such file or directory at /nix/store/14d7qr5sfw9v05p2hc9h467cnxnbr6i1-perl-IO-Tty-1.12/lib/perl5/site_perl/5.22.2/x86_64-linux-thread-multi/IO/Pty.pm line 24.
pty_allocate(nonfatal): getpt(): No such file or directory at /nix/store/14d7qr5sfw9v05p2hc9h467cnxnbr6i1-perl-IO-Tty-1.12/lib/perl5/site_perl/5.22.2/x86_64-linux-thread-multi/IO/Pty.pm line 24.
pty_allocate(nonfatal): openpty(): No such file or directory at /nix/store/14d7qr5sfw9v05p2hc9h467cnxnbr6i1-perl-IO-Tty-1.12/lib/perl5/site_perl/5.22.2/x86_64-linux-thread-multi/IO/Pty.pm line 24.
pty_allocate(nonfatal): open(/dev/ptmx): No such file or directory at /nix/store/14d7qr5sfw9v05p2hc9h467cnxnbr6i1-perl-IO-Tty-1.12/lib/perl5/site_perl/5.22.2/x86_64-linux-thread-multi/IO/Pty.pm line 24.
Cannot open a pty at /nix/store/k73dbm2s3kz7f8hvkinqsary635rvxj6-nixos-test-driver/bin/.nixos-test-driver-wrapped line 32.
cleaning up
builder for ‘/nix/store/2db5an2sxixml7ccyvfi58chl2p0lmg5-vm-test-run-misc.drv’ failed with exit code 2
error: build of ‘/nix/store/2db5an2sxixml7ccyvfi58chl2p0lmg5-vm-test-run-misc.drv’ failed
```
### Steps to reproduce

1. `nix-build -A tests.misc.x86_64-linux nixos/release.nix`

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...) 4450327c062a41f7df2f6756057df4ebb6548011 (with unrelated patches on top)
* Nix version: (run `nix-env --version`) `1.12pre4997_1351b0d`
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) `17.03.git.181455c7d027`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22868
