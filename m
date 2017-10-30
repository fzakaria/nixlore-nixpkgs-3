From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-store --repair does not work as expected
Date: Mon, 30 Oct 2017 15:00:57 +0000
Message-ID: <30971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30971
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While updating I lost power. Now have some corrupted binaries.

`nix-store --repair` does not work expected. Or am I mising some important steps?

btw. Deleting the directories and 'repairing' does restore the corrupt version, so I assume some cache is corrupted.

```
root ~ # nix-store --verify-path /nix/store/wg4cq567m029a2d9mz1ciq0p7m736wml-gnupg-2.2.1 
path ‘/nix/store/wg4cq567m029a2d9mz1ciq0p7m736wml-gnupg-2.2.1’ was modified! expected hash ‘fd269faf84f5db993902071f53ac7a26b920a6f31abe84efb71c29d5e3a12d8a’, got ‘4867fc0fa0674858fa377ad5de32e6a316c74bc9b888279882fd143dba655fe2’
root ~ # nix-store --repair-path /nix/store/wg4cq567m029a2d9mz1ciq0p7m736wml-gnupg-2.2.1
fetching path ‘/nix/store/wg4cq567m029a2d9mz1ciq0p7m736wml-gnupg-2.2.1’...

*** Downloading ‘https://cache.nixos.org/nar/1nrbc3qm6i9z8vnclpddl8cxdi4vl1mbkv1yrffcrc0883cdbfsc.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/wg4cq567m029a2d9mz1ciq0p7m736wml-gnupg-2.2.1’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 2090k  100 2090k    0     0  2090k      0  0:00:01 --:--:--  0:00:01 7831k

root ~ # nix-store --verify-path /nix/store/wg4cq567m029a2d9mz1ciq0p7m736wml-gnupg-2.2.1
path ‘/nix/store/wg4cq567m029a2d9mz1ciq0p7m736wml-gnupg-2.2.1’ was modified! expected hash ‘fd269faf84f5db993902071f53ac7a26b920a6f31abe84efb71c29d5e3a12d8a’, got ‘4867fc0fa0674858fa377ad5de32e6a316c74bc9b888279882fd143dba655fe2’
root ~ # xxd /nix/store/wg4cq567m029a2d9mz1ciq0p7m736wml-gnupg-2.2.1/bin/gpg2 | head
00000000: 0000 0000 0000 0000 0000 0000 0000 0000  ................
00000010: 0000 0000 0000 0000 0000 0000 0000 0000  ................
00000020: 0000 0000 0000 0000 0000 0000 0000 0000  ................
00000030: 0000 0000 0000 0000 0000 0000 0000 0000  ................
00000040: 0000 0000 0000 0000 0000 0000 0000 0000  ................
00000050: 0000 0000 0000 0000 0000 0000 0000 0000  ................
00000060: 0000 0000 0000 0000 0000 0000 0000 0000  ................
00000070: 0000 0000 0000 0000 0000 0000 0000 0000  ................
00000080: 0000 0000 0000 0000 0000 0000 0000 0000  ................
00000090: 0000 0000 0000 0000 0000 0000 0000 0000  ................
```

### Steps to reproduce

Since all binaries contain NULL-Bytes only. I suppose reproduction can be achived with `dd if=/dev/zero of=...` or similar.


## Technical details

* System: 18.03pre118631.66b63d2f5a
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 18.03pre118631.66b63d2f5a
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30971
