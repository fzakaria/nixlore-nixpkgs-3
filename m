From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rxvt_unicode.terminfo broken
Date: Thu, 02 Mar 2017 18:45:24 +0000
Message-ID: <23402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23402
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Add rxvt_unicode.terminfo does nothing. Either in the system or user profile, terminfo will not register and user receives
```
/nix/store/jj2q4sqn2601sawn1n9j5s7dy8pmsvc4-set-environment:41: can't find terminal definition for rxvt-unicode-256color
```
### Steps to reproduce

Add rxvt_unicode.terminfo to environment.systemPackages or install with `nix-env -iA nixos.rxvt_unicode.terminfo`.

Launch urxvt and ssh to NixOS machine. Error message is displayed.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
~> nixos-version                                                                                                                                                                                               
16.09.1779.05db33f (Flounder)
~> nix-env --version                                                                                                                                                                                             
nix-env (Nix) 1.11.6
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23402
