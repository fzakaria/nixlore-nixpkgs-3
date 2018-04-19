From: "dylex" <dylex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: procps-ng 3.3.13 source changed?
Date: Thu, 19 Apr 2018 13:57:28 +0000
Message-ID: <39154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39154
X-GitHub-Login: dylex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Building procps-ng from current master gives:
```
trying https://gitlab.com/procps-ng/procps/repository/archive.tar.gz?ref=v3.3.13
unpacking source archive /dev/shm/nix-build-source.drv-0/archive.tar.gz?ref=v3.3.13
fixed-output derivation produced path '/nix/store/djgz5mj4sw2d8wba3jh3zwk6kns5ravy-source' with sha256 hash '0l2xfm3vr8qpzvdnkcvmfj1rdw6lxx840zw9vp0z9f008y5fc31g' instead of the expected hash '0r3h9adhqi5fi62lx65z839fww35lfh2isnknhkaw71xndjpzr0q'
```

Just updating the sha256 in the fetch leads to a patch error later on, so it seems like the source must have changed.

### Steps to reproduce

`nix-build -A procps-ng`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-693.5.2.el7.x86_64, CentOS Linux, 7 (Core)`
 - multi-user?: `no`
 - sandbox: `yes` (not really -- not sure why nix-info thinks otherwise)
 - version: `nix-env (Nix) 2.0`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39154
