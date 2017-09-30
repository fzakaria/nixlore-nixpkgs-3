From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitcoinarmory segfaults in nixos-unstable
Date: Sat, 30 Sep 2017 14:55:18 +0000
Message-ID: <29956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29956
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

@elitak

After installing `bitcoinarmory`, this happens:

```
$ ArmoryDB --version
zsh: segmentation fault  ./ArmoryDB --version

$ file -L $(which ArmoryDB)
/run/current-system/sw/bin/ArmoryDB: ELF 64-bit LSB executable, x86-64, version 1 (GNU/Linux), dynamically linked, interpreter /nix/store/q0prbrw9n7h2sjqmla8ac32lfyq0w91z-glibc-2.25-49/lib/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, not stripped

$ ldd $(which ArmoryDB)
        not a dynamic executable
```

### Steps to reproduce

1. Install `bitcoinarmory` from `nixos-unstable` — c8e7aab0c8bae8a49ec5bd87ace65b237c8e3d18.
1. Run `ArmoryDB --version`.

## Technical details

* System: 17.03.1844.83706dd49f (Gorilla)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "17.03.1844.83706dd49f"
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29956
