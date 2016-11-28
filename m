From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Succeeding pythonPackages opencv & netcdf4 not in binary cache
Date: Mon, 28 Nov 2016 09:07:13 +0000
Message-ID: <20764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20764
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The two packages `pythonPackages.opencv` and `pythonPackages.netcdf4` build fine on my NixOS virtual machine. But hydra does not provide any binaries for these packages.
For netcdf4 I can find a page which states: "it was removed from the jobset": http://hydra.nixos.org/job/nixpkgs/trunk/python27Packages.netcdf4.x86_64-linux
And for opencv I cannot even find the pythonPackages one: http://hydra.nixos.org/search?query=opencv

As I rely on the binary cache on my machine this is a bit of a bummer for me. (Our admin did only provide me with a `/nix` symlink on my main machine instead of a mount and thus all local builds fail due to this impurity.)

What is the reason that those packages don't show up on hydra? How do jobs get on the http://hydra.nixos.org/jobset/nixpkgs/trunk jobset?

### Steps to reproduce
All the following commands start a successful build instead of fetching from cache.
```
nix-shell -p python27Packages.opencv
nix-shell -p python35Packages.opencv
nix-shell -p python27Packages.opencv3
nix-shell -p python35Packages.opencv3
nix-shell -p python27Packages.netcdf4
nix-shell -p python35Packages.netcdf4
```


## Technical details

* System: openSUSE 13.2
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "17.03pre96125.a6f392a"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20764
