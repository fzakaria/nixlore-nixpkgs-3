From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrapped gcc -V error message is not correct
Date: Tue, 13 Jun 2017 15:19:55 +0000
Message-ID: <26556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26556
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
nix-shell -p gcc48 --run "gcc -V"
gcc: error: unrecognized command line option ‘-V’
gcc: error: unrecognized command line option ‘-fstack-protector-strong’
gcc: fatal error: no input files
compilation terminated.
```
While it should be (I think):
```
nix-shell -p gcc48 --run "gcc -V"
gcc: error: unrecognized command line option ‘-V’
gcc: fatal error: no input files
compilation terminated.
```
### Steps to reproduce
Just run `gcc -V` and check if the output contains
`gcc: error: unrecognized command line option ‘-fstack-protector-strong’`

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
unstable and 16.09
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26556
