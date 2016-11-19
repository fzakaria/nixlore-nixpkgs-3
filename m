From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Franz will not start with grsec
Date: Sat, 19 Nov 2016 03:26:51 +0000
Message-ID: <20539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20539
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When trying to start `Franz`, it prints the following into the system log:
```
Nov 18 22:10:09 nixus kernel: grsec: denied RWX mmap of <anonymous mapping> by /nix/store/4lqxlyz6r9xj9az0iapm3zwvzai4g1la-franz-4.0.4/share/franz/Franz[Franz:3991] uid/euid:1000/1000 gid/egid:100/100, parent /nix/store/jq0zgpz3cwjk14n5k60zcmxdl4rq8w6b-zsh-5.2/bin/zsh[zsh:3988] uid/euid:1000/1000 gid/egid:100/100
```
There is no output whatsoever on the command line and the application does not return to the prompt either.

### Steps to reproduce
- Activate grsecurity NixOS module
- Use grsec_nixos kernel
- Install Franz
- Open Terminal
- Issue `Franz`

## Technical details

* System: 17.03.git.775a729 (Gorilla)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "17.03pre95730.ba73dbb"

/cc @joachifm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20539
