From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nox is broken
Date: Sun, 25 Jun 2017 14:09:08 +0000
Message-ID: <26843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26843
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Nox is broken

### Steps to reproduce

Install nox
run it:
```
nox virtualbox
Traceback (most recent call last):
  File "/nix/store/prfzq2z1nk95jklmzaabdbnnsyqgwk8k-nox-0.0.5/bin/.nox-wrapped", line 8, in <module>
    from nox.search import main
  File "/nix/store/prfzq2z1nk95jklmzaabdbnnsyqgwk8k-nox-0.0.5/lib/python3.6/site-packages/nox/search.py", line 8, in <module>
    from .cache import region
  File "/nix/store/prfzq2z1nk95jklmzaabdbnnsyqgwk8k-nox-0.0.5/lib/python3.6/site-packages/nox/cache.py", line 1, in <module>
    from dogpile.cache import make_region
ModuleNotFoundError: No module named 'dogpile.cache'
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

nixos-version
17.09pre109180.0d4431cfe9 (Hummingbird)

* Nix version: (run `nix-env --version`)

nix-env --version
nix-env (Nix) 1.11.10

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.09pre109180.0d4431cfe9"

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

grep build-use-sandbox /etc/nix/nix.conf
build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26843
