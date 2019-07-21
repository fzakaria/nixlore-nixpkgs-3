From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Docker fails to update resolv.conf within container
Date: Sun, 21 Jul 2019 19:37:51 +0000
Message-ID: <65239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65239
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Docker uses inotify to watch for changes[1] of the host `/etc/resolv.conf` and to update all container `resolv.conf` accordingly. It seems that `/etc/resolv.conf` being a symlink blocks this from functioning correctly.

```
$ ls -l /etc/resolv.conf
lrwxrwxrwx 1 root root 23 21. Jul 21:22 /etc/resolv.conf -> /etc/static/resolv.conf
$ realpath /etc/resolv.conf
/run/systemd/resolve/stub-resolv.conf
```

[1] https://docs.docker.com/v17.09/engine/userguide/networking/default_network/configure-dns/


### Steps to reproduce

1. Start a docker container
2. Change network
3. Host and container resolv.conf will differ but shouldn't

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65239
