From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between system-essential packages
Date: Tue, 26 Feb 2019 05:08:40 +0000
Message-ID: <55886.c467297318@nixpkgs.nixlore.dev>
In-Reply-To: <55886@nixpkgs.nixlore.dev>
References: <55886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55886#issuecomment-467297318
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproducible way to see these collisions:

With a file `nixpkgs/vm.nix` set to
```
{...}: {}
```
I ran
```
nixos-shell
```
in the 7f35ed9df40  (the latest commit on the `release-19.03` branch), and I get these collision messages:
```
collision between `/nix/store/8sj7f49hq62bgn66qkhjdiq5k1knk7pi-systemd-239.20190219/bin/resolvconf' and `/nix/store/qrwvyvrnvvs4isjrmzpi4y8abhnlnjvx-openresolv-3.9.0/bin/resolvconf'
collision between `/nix/store/8sj7f49hq62bgn66qkhjdiq5k1knk7pi-systemd-239.20190219/sbin/resolvconf' and `/nix/store/qrwvyvrnvvs4isjrmzpi4y8abhnlnjvx-openresolv-3.9.0/sbin/resolvconf'
collision between `/nix/store/gnyad5wqf37ggwcdrp5rxjbxi8ciyx87-getent-1003.1-2008/bin/getent' and `/nix/store/p1aicp5gllvlnnr8a49i3inrgal1w812-glibc-2.27-bin/bin/getent'
collision between `/nix/store/q5lbfi48m8ghkkciwwldpxwyhp68jrmg-getconf-1003.1-2008/bin/getconf' and `/nix/store/p1aicp5gllvlnnr8a49i3inrgal1w812-glibc-2.27-bin/bin/getconf'
collision between `/nix/store/r6mklr53a3fs5197fz4rl7i5937bw9af-gnutar-1.31/libexec/rmt' and `/nix/store/ays51n1vgklzynpsifk6gjcplfrabaz4-cpio-2.12/libexec/rmt'
collision between `/nix/store/r6mklr53a3fs5197fz4rl7i5937bw9af-gnutar-1.31/share/man/man8/rmt.8.gz' and `/nix/store/ays51n1vgklzynpsifk6gjcplfrabaz4-cpio-2.12/share/man/man8/rmt.8.gz'
collision between `/nix/store/c8nja3vqayc6xl9bpjhn493j99djhjqm-procps-3.3.15/bin/kill' and `/nix/store/iwip9xwp1rrfkilq9wgcgqyqc1nv12p6-coreutils-8.30/bin/kill'
collision between `/nix/store/c8nja3vqayc6xl9bpjhn493j99djhjqm-procps-3.3.15/bin/uptime' and `/nix/store/iwip9xwp1rrfkilq9wgcgqyqc1nv12p6-coreutils-8.30/bin/uptime'
collision between `/nix/store/c8nja3vqayc6xl9bpjhn493j99djhjqm-procps-3.3.15/share/man/man1/kill.1.gz' and `/nix/store/iwip9xwp1rrfkilq9wgcgqyqc1nv12p6-coreutils-8.30/share/man/man1/kill.1.gz'
collision between `/nix/store/c8nja3vqayc6xl9bpjhn493j99djhjqm-procps-3.3.15/share/man/man1/uptime.1.gz' and `/nix/store/iwip9xwp1rrfkilq9wgcgqyqc1nv12p6-coreutils-8.30/share/man/man1/uptime.1.gz'
collision between `/nix/store/mnnx1yny4b43djzpcbi5z7236bcsfr1b-util-linux-2.33.1-bin/bin/kill' and `/nix/store/iwip9xwp1rrfkilq9wgcgqyqc1nv12p6-coreutils-8.30/bin/kill'
collision between `/nix/store/mnnx1yny4b43djzpcbi5z7236bcsfr1b-util-linux-2.33.1-bin/sbin/kill' and `/nix/store/c8nja3vqayc6xl9bpjhn493j99djhjqm-procps-3.3.15/sbin/kill'
collision between `/nix/store/fkjxdnsv03k8m8ysc248sv0fdchl511b-util-linux-2.33.1-man/share/man/man1/kill.1.gz' and `/nix/store/iwip9xwp1rrfkilq9wgcgqyqc1nv12p6-coreutils-8.30/share/man/man1/kill.1.gz'
```
