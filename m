From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pypi2nix: No module named 'pkg_resources'
Date: Thu, 09 Mar 2017 01:24:18 +0000
Message-ID: <23656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23656
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
rasen@Larry ~/nixpkgs> nix-build -A pypi2nix
/nix/store/i92z0s0w9a7k9p3wd2zz8fglcd7f134r-pypi2nix-1.6.0
rasen@Larry ~/nixpkgs> ./result/bin/pypi2nix 
Traceback (most recent call last):
  File "/nix/store/i92z0s0w9a7k9p3wd2zz8fglcd7f134r-pypi2nix-1.6.0/bin/.pypi2nix-wrapped", line 2, in <module>
    import pypi2nix.cli
  File "/nix/store/i92z0s0w9a7k9p3wd2zz8fglcd7f134r-pypi2nix-1.6.0/pkgs/pypi2nix/cli.py", line 9, in <module>
    import pypi2nix.stage2
  File "/nix/store/i92z0s0w9a7k9p3wd2zz8fglcd7f134r-pypi2nix-1.6.0/pkgs/pypi2nix/stage2.py", line 9, in <module>
    import pkg_resources
ImportError: No module named 'pkg_resources'
```
### Steps to reproduce
```
nix-build -A pypi2nix
./result/bin/pypi2nix
```
## Technical details

* System: 17.03.git.1aa77d0519 (Gorilla)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: 17.09.git.3c02be6

/cc @garbas

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23656
