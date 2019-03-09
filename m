From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improve setup.sh performance
Date: Sat, 09 Mar 2019 06:22:15 +0000
Message-ID: <57106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57106
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

setup.sh has gotten pretty slow. There are probably some performance improvements we can make to the script. Here are some starter benchmarks:

```
$ time nix-shell -A hello --run echo
nix-shell -A hello --run echo  1.19s user 0.63s system 91% cpu 1.995 total
```

```
$ time nix-shell -A inkscape --run echo
nix-shell -A inkscape --run echo  11.02s user 12.15s system 91% cpu 25.351 total
```

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57106
