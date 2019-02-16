From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Collision between system-essential packages
Date: Sat, 16 Feb 2019 09:10:56 +0000
Message-ID: <55886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55886
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have installed a very barebones server with NixOS. Whenever I run `nixos-rebuild` it shows the following warnings:

```
collision between `/nix/store/vyq3g7s0adhsg98vynbgvhlzcnq614r1-systemd-239.20190110/sbin/resolvconf' and `/nix/store/5m7kwh9495zqpd63sj3pl6pqcb9k7fph-openresolv-3.9.0/sbin/resolvconf'
collision between `/nix/store/vyq3g7s0adhsg98vynbgvhlzcnq614r1-systemd-239.20190110/bin/resolvconf' and `/nix/store/5m7kwh9495zqpd63sj3pl6pqcb9k7fph-openresolv-3.9.0/bin/resolvconf'
collision between `/nix/store/xmyw5h1bf7qvkqc1hchr5wqri58v9pxd-getent-1003.1-2008/bin/getent' and `/nix/store/5arqv53qr6dzrzcs88dnssalgwnrj9cy-glibc-2.27-bin/bin/getent'
collision between `/nix/store/vmbynab44f4bnqhxpadjr8qrnh572nfc-getconf-1003.1-2008/bin/getconf' and `/nix/store/5arqv53qr6dzrzcs88dnssalgwnrj9cy-glibc-2.27-bin/bin/getconf'
collision between `/nix/store/4s97950k4iibphwq5is0y2f64c5v7mbc-gnutar-1.31/libexec/rmt' and `/nix/store/z571hvkn00gzc2m9zlrw8h1l9n0pa65x-cpio-2.12/libexec/rmt'
collision between `/nix/store/4s97950k4iibphwq5is0y2f64c5v7mbc-gnutar-1.31/share/man/man8/rmt.8.gz' and `/nix/store/z571hvkn00gzc2m9zlrw8h1l9n0pa65x-cpio-2.12/share/man/man8/rmt.8.gz'
collision between `/nix/store/8d0hpg4j25bw3c3bkc7bd5cc52rrf5nw-procps-3.3.15/bin/uptime' and `/nix/store/brwmxi4vnd8byrf2mmd0xjxa679ndddm-coreutils-8.30/bin/uptime'
collision between `/nix/store/8d0hpg4j25bw3c3bkc7bd5cc52rrf5nw-procps-3.3.15/bin/kill' and `/nix/store/brwmxi4vnd8byrf2mmd0xjxa679ndddm-coreutils-8.30/bin/kill'
collision between `/nix/store/8d0hpg4j25bw3c3bkc7bd5cc52rrf5nw-procps-3.3.15/share/man/man1/kill.1.gz' and `/nix/store/brwmxi4vnd8byrf2mmd0xjxa679ndddm-coreutils-8.30/share/man/man1/kill.1.gz'
collision between `/nix/store/8d0hpg4j25bw3c3bkc7bd5cc52rrf5nw-procps-3.3.15/share/man/man1/uptime.1.gz' and `/nix/store/brwmxi4vnd8byrf2mmd0xjxa679ndddm-coreutils-8.30/share/man/man1/uptime.1.gz'
collision between `/nix/store/mbkp2r3ifzrqfy83a1yqln87md0mzg6q-util-linux-2.33.1-bin/sbin/kill' and `/nix/store/8d0hpg4j25bw3c3bkc7bd5cc52rrf5nw-procps-3.3.15/sbin/kill'
collision between `/nix/store/mbkp2r3ifzrqfy83a1yqln87md0mzg6q-util-linux-2.33.1-bin/bin/kill' and `/nix/store/brwmxi4vnd8byrf2mmd0xjxa679ndddm-coreutils-8.30/bin/kill'
collision between `/nix/store/4gfrafldk8n66wnzgbjwlfls47h573ym-util-linux-2.33.1-man/share/man/man1/kill.1.gz' and `/nix/store/brwmxi4vnd8byrf2mmd0xjxa679ndddm-coreutils-8.30/share/man/man1/kill.1.gz'
```

I get that it does not matter _that_ much which of these are used, but it makes these commands not very transparent. Why is `resolvconf` being used from `systemd` and not `openresolv`, while `openresolv` is apparently part of `systemPackages`?

Should we make sure these packages will not both be part of `systemPackages` or should we make sure the files are only available in one of the two packages?

### Steps to reproduce

1. Set up a minimal version of NixOS.
2. Run `nixos-rebuild switch`
3. Watch the log

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.98, NixOS, 19.03pre169106.1a88aa9e0cd (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.1`
 - channels(root): `"nixos-19.03pre169108.36f31600749, nixpkgs-19.03pre169106.1a88aa9e0cd"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55886
