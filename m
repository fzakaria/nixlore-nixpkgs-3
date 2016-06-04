From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to install virtualenvwrapper for Python 3.5
Date: Sat, 04 Jun 2016 11:26:48 +0000
Message-ID: <15973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15973
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to install `python35Packages.virtualenvwrapper` gives the following build error:
```
error: sphinx-1.2.3 not supported for interpreter python3.5m
```
I don't understand why `virtualenvwrapper` is concerned about `sphinx` package??
### Steps to reproduce

Add the following to `environment.systemPackages = with pkgs;` list:
```
   python35Packages.virtualenvwrapper
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
# nixos-version
16.03.898.3111985 (Emu)
```
- Nix version: (run `nix-env --version`)
```
# nix-env --version
nix-env (Nix) 1.11.2
```
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
# nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.03.898.3111985"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15973
