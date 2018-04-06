From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell -A pkgs.binutils pull unwanted bootstrap parts
Date: Fri, 06 Apr 2018 11:56:22 +0000
Message-ID: <38507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38507
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
[avn@bulldozer:pts/12]~/nixos/nixpkgs1% nix-shell -A pkgs.binutils                                                                                                             
these paths will be fetched (10.69 MiB download, 22.98 MiB unpacked):
  /nix/store/3r23q3p2v7k5aahxicf8rjlcylmaaq6p-patchelf-0.9
  /nix/store/6s5g9aaidr5ngqvrv1dpwxrn817fdg88-glibc-2.26-131-static
  /nix/store/74pyz5vmj84pabb3cgickq32cjhcib1j-glibc-2.26-131-debug
  /nix/store/9hhckfqihkn5izlqk605kfzjlqmi1m4s-xz-5.2.3
  /nix/store/cwy1gn20kp8ysw2p8qdyn6pfqsrnd5ls-xz-5.2.3-bin
  /nix/store/dnsdzwg90mfpqd777wkdb8bma0ffph38-bootstrap-stage4-stdenv-linux
  /nix/store/fx00n1d1s16rrlir6n7pb3ip7wkqxx0f-bootstrap-stage0-glibc
  /nix/store/ixi9nmygvqr8hqkxx3kq29w1ll09kajk-gnugrep-3.1-info
  /nix/store/yfmdphia352d32xrmhg8hnq84incyifq-coreutils-8.29-info
copying path '/nix/store/yfmdphia352d32xrmhg8hnq84incyifq-coreutils-8.29-info' from 'http://cache.nixos.org'...
copying path '/nix/store/fx00n1d1s16rrlir6n7pb3ip7wkqxx0f-bootstrap-stage0-glibc' from 'http://cache.nixos.org'...
copying path '/nix/store/74pyz5vmj84pabb3cgickq32cjhcib1j-glibc-2.26-131-debug' from 'http://cache.nixos.org'...
copying path '/nix/store/6s5g9aaidr5ngqvrv1dpwxrn817fdg88-glibc-2.26-131-static' from 'http://cache.nixos.org'...
copying path '/nix/store/ixi9nmygvqr8hqkxx3kq29w1ll09kajk-gnugrep-3.1-info' from 'http://cache.nixos.org'...
copying path '/nix/store/3r23q3p2v7k5aahxicf8rjlcylmaaq6p-patchelf-0.9' from 'http://cache.nixos.org'...
copying path '/nix/store/9hhckfqihkn5izlqk605kfzjlqmi1m4s-xz-5.2.3' from 'http://cache.nixos.org'...
copying path '/nix/store/cwy1gn20kp8ysw2p8qdyn6pfqsrnd5ls-xz-5.2.3-bin' from 'http://cache.nixos.org'...
copying path '/nix/store/dnsdzwg90mfpqd777wkdb8bma0ffph38-bootstrap-stage4-stdenv-linux' from 'http://cache.nixos.org'...
```

### Steps to reproduce

```
    nix-shell -A pkgs.binutils
```

## Technical details

```
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 2.0, channels(root): "nixos-15.05pre58357.a869c83", nixpkgs: /home/avn/nixos/nixpkgs
```
Just as side-note:  channels never used on this system, nix-path was set to git checkout from beginning.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38507
