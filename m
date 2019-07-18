From: "feijoas" <feijoas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: warning: unable to download: HTTP error 200 (curl error: Timeout was reached);
Date: Thu, 18 Jul 2019 07:29:43 +0000
Message-ID: <65015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65015
X-GitHub-Login: feijoas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since a few days I am getting a curl timeout when installing the dependencies mono and a few others:
```

nix-shell -p mono
these paths will be fetched (195.30 MiB download, 771.40 MiB unpacked):
  /nix/store/0qqk6rlh0nrxvwhnxjqij0f71hwg0p3h-mesa-19.1.1-dev
  /nix/store/1bsdnvj90a6akngbi0lqqqdlv3h1pkqh-libgdiplus-5.6.1
  /nix/store/2acc44zvbm4j9dbw2l302sqp8mramda1-mono-5.20.1.27
  /nix/store/dadshmwrrxqsirphbry7n456hhxd8ras-ncurses-6.1-20190112-dev
  /nix/store/jkvs9bvqpg5gfb7xg48l4adx6ylvbnnv-mesa-19.1.1-drivers
  /nix/store/s4gx744wnfripgai2vn463lbqzbrbjwa-libGL-1.0.0-dev
  /nix/store/y0yh686dqiwq4m32vfc495ikr64ja48y-cairo-1.16.0-dev
copying path '/nix/store/dadshmwrrxqsirphbry7n456hhxd8ras-ncurses-6.1-20190112-dev' from 'https://cache.nix
os.org'...
copying path '/nix/store/jkvs9bvqpg5gfb7xg48l4adx6ylvbnnv-mesa-19.1.1-drivers' from 'https://cache.nixos.or
g'...
ncopying path '/nix/store/0qqk6rlh0nrxvwhnxjqij0f71hwg0p3h-mesa-19.1.1-dev' from 'https://cache.nixos.org'.
..
copying path '/nix/store/s4gx744wnfripgai2vn463lbqzbrbjwa-libGL-1.0.0-dev' from 'https://cache.nixos.org'..
.
copying path '/nix/store/y0yh686dqiwq4m32vfc495ikr64ja48y-cairo-1.16.0-dev' from 'https://cache.nixos.org'.
..
copying path '/nix/store/1bsdnvj90a6akngbi0lqqqdlv3h1pkqh-libgdiplus-5.6.1' from 'https://cache.nixos.org'.
..
copying path '/nix/store/2acc44zvbm4j9dbw2l302sqp8mramda1-mono-5.20.1.27' from 'https://cache.nixos.org'...
warning: unable to download 'https://cache.nixos.org/nar/0n3l6bnhv6r2r452szsv6xgqrmfyrf87yj0ma3a79bb37mf49cj6.nar.xz': HTTP error 200 (curl error: Timeout was reached); retrying in 308 ms
error 9 while decompressing xz file
error: build of '/nix/store/rnnlz1rgvqaq5bavcaix6gphf1dkxz4h-mono-5.20.1.27.drv' failed
```

I tried switching the cache from 151.101.194.217 to 151.101.66.217, but without any effect.


### Steps to reproduce

`nix-shell -p mono`

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.57, NixOS, 19.09pre184803.d567c486ca5 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(user): `"home-manager"`
 - channels(root): `"nixos-19.09pre185176.1036dc66416, nixpkgs-19.09pre185562.00ef72610c8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

```
sudo nix-channel --list
nixos https://nixos.org/channels/nixos-unstable
nixpkgs https://nixos.org/channels/nixpkgs-unstable
```

Here the output of the cloudfront.sh script from https://cache.nixos.org:
http://ix.io/1OOI

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65015
