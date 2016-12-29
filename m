From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: light broken because tries to use `/etc`
Date: Thu, 29 Dec 2016 14:27:11 +0000
Message-ID: <21499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21499
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`light` doesn't work because it tries to use `/etc`.

### Steps to reproduce
```
$ light -G -v 3
error: "/etc/light does not exist and could not be created", in "src/light.c" on line 244.
error: "Initialization failed", in "src/main.c" on line 13.
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
$ nixos-version
17.03pre96799.571cf4f2 (Gorilla)
```
* Nix version: (run `nix-env --version`)
```
$ nix-env --version
nix-env (Nix) 1.11.4
```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03pre96799.571cf4f2"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21499
