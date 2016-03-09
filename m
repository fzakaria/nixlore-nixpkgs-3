From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium - Invalid ELF Header
Date: Wed, 09 Mar 2016 09:28:04 +0000
Message-ID: <13788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13788
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: (run `uname -a`)
  Linux subi 4.4.4 #1-NixOS SMP Thu Mar 3 23:10:04 UTC 2016 x86_64 GNU/Linux
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  16.09pre78286.0bf8a1a (Emu)
- Nix version: (run `nix-env --version`)
  nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
  root@subi:~# nix-instantiate --eval 'chromium-browser' -A lib.nixpkgsVersion
  error: getting status of ‘/root/chromium-browser’: No such file or directory
## Describe your issue here

Chromium doesn't start anymore. It's giving out:
```
hyper@subi:~$ chromium-browser
/nix/store/a8ph6hqzwzrqx9rhapdv82c067s8jn66-chromium-49.0.2623.75/libexec/chromium/chromium: error while loading shared libraries: /nix/store/3mj3hhnfapl1nczbc5hs1psbr0nf1ap7-snappy-1.1.3/lib/libsnappy.so.1: invalid ELF header
```
### Expected result

Chromium should start
### Actual result

Fails to start
### Steps to reproduce

Latest unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13788
