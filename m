From: "svend" <svend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-git: fails with rev containing "/"
Date: Mon, 14 Mar 2016 18:45:40 +0000
Message-ID: <13921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13921
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

To make sure that we are on the same page:
- Kernel: Darwin 15.3.0 Darwin Kernel Version 15.3.0: Thu Dec 10 18:40:58 PST 2015; root:xnu-3248.30.4~1/RELEASE_X86_64 x86_64 i386 MacBookPro12,1 Darwin
- System: OS X 10.11.3
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre78763.06bebed"
## Describe your issue here

nix-prefetch-git fails when the revision contains a slash. I believe this started with https://github.com/NixOS/nixpkgs/commit/02f5a01c196bd68700d1122b4a88dbdad48e1393.
### Expected result

nix-prefetch-git should output the repository information.
### Actual result

nix-prefetch-git fails with "No such file or directory"
### Steps to reproduce

```
 nix-prefetch-git --rev refs/heads/emacs-25 --url git://git.sv.gnu.org/emacs.git
mkdir: cannot create directory ‘/var/folders/8k/bl8cjsgx2hn19vwkwg467s0h000_9s/T//git-checkout-tmp-fWItZ5AO/emacs-refs/he’: No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13921
