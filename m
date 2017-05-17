From: "zielmicha" <zielmicha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Closure size: Docker depends on GCC and Go
Date: Wed, 17 May 2017 16:43:01 +0000
Message-ID: <25861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25861
X-GitHub-Login: zielmicha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Closure of Docker contains GCC and Go, but they are not needed. [docker/default.nix](https://github.com/NixOS/nixpkgs/blob/f3c989babdcadb296b8e98b8b7572d229a3838fb/pkgs/applications/virtualization/docker/default.nix#L135) at least seems to try to remove the references to GCC, but it fails (`docker` binary contains the string `/nix/store/haqh3hshg8w1779xgyzr4pk9q706ra30-gcc-5.4.0/`).

### Steps to reproduce

```
$ nix-env -i docker
$ du -sch $(nix-store -qR /nix/store/ncx58msanqw9kr713swbrkzv0zn2qjrs-docker-1.10.3) | sort -h 
11M	/nix/store/07axizqswlwc819xcd8dk2m1q0ylddmh-coreutils-8.25
12M	/nix/store/dh5wwrzyva4yp6inmf7534vrnj3hq89l-ncurses-6.0
20M	/nix/store/hz458cm56al0zgn1blrk7fyzbrbxy3fr-systemd-231
22M	/nix/store/98s2znxww6x7h2ch7cj1w5givahxmdna-glibc-2.23
40M	/nix/store/ncx58msanqw9kr713swbrkzv0zn2qjrs-docker-1.10.3
51M	/nix/store/3wl86vswinz1cam7jmzdvvaglg2566l6-python-2.7.12
116M	/nix/store/haqh3hshg8w1779xgyzr4pk9q706ra30-gcc-5.4.0
170M	/nix/store/vdmxbdp21d2fw8dv7d536vyfd9bs6hv1-go-1.4.3
538M	total
```

## Technical details

* System: Ubuntu 16.04
* Nix version: nix-env (Nix) 1.11.2
* Nixpkgs version: "16.09pre87900.c062028"
* Sandboxing enabled: not applicable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25861
