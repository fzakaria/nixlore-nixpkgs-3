From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: raspberrypifw binaries do not work on raspberrypi3
Date: Mon, 02 Oct 2017 17:59:57 +0000
Message-ID: <30026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30026
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to run any of the binaries packaged in raspberrypifw (more specifically i was looking for vcgencmd) on my raspberrypi3 i get:
```command
[nix-shell:/var/src/nixpkgs]$ vcgencmd 
bash: /nix/store/75kzz46fpnb37jv6r2pd8y7zdjg4l5mg-raspberrypi-firmware-1.20170811/bin/vcgencmd: Accessing a corrupted shared library
```


### Steps to reproduce
```
nix-shell -p raspberrypifw --run vcgencmd
```

## Technical details

* System: 18.03pre-git (Impala)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: 18.03pre-git, rev: 799435b7cab97a39893a104999b3bc589e1172b1
* Sandboxing enabled: true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30026
