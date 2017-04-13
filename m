From: "vielmetti" <vielmetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: arm64: no go (golang is not supported)
Date: Thu, 13 Apr 2017 15:59:28 +0000
Message-ID: <24878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24878
X-GitHub-Login: vielmetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

go (golang) not supported on aarch64

### Steps to reproduce
```
[root@ed-nixos-nrt-2:/etc/nixos]# nix-env --install go --show-trace
installing 'go-1.8'
error: while evaluating the attribute 'disallowedReferences' of the derivation 'go-1.8' at /nix/store/cbwpjf6fw9d7w1zb0rxdm8mhaxzr3y31-nixos-17.09.git.01a8de9/nixos/pkgs/development/compilers/go/1.8.nix:26:3:
while evaluating the attribute 'GOARCH' of the derivation 'go-1.4-bootstrap-20161024' at /nix/store/cbwpjf6fw9d7w1zb0rxdm8mhaxzr3y31-nixos-17.09.git.01a8de9/nixos/pkgs/development/compilers/go/1.4.nix:11:3:
Unsupported system
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
[root@ed-nixos-nrt-2:/etc/nixos]# nixos-version && nix-env --version && nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
17.09.git.01a8de9 (Hummingbird)
nix-env (Nix) 1.11.8
"17.09.git.01a8de9"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24878
