From: "erlandsona" <erlandsona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Leading dot in repo name throwing illegal name error - fetchFromBitbucket, fetchFromGitHub, nix-prefetch-git
Date: Wed, 27 Jul 2016 05:10:27 +0000
Message-ID: <17291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17291
X-GitHub-Login: erlandsona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why aren't leading dots allowed in the repo name for them to be valid Nix expressions / derivations?
## Issue description

The following all fail with the following `error: illegal name: `.dotfiles`` 
nix-prefetch-git
fetchFromGitHub - in nix-repl
fetchFromBitbucket - in nix-repl
### Steps to reproduce

nix-prefetch-git https://bitbucket.org/erlandsona/.dotfiles
or in a nix-repl

```
fetchFromBitbucket { owner = "erlandsona"; repo = ".dotfiles"; rev = "6a7f45c3d5dd73d61f2c46eb4339ae1626d58e02"; sha256 = "1234"; }
```
## Technical details
- System: NixOS in a VirtualBox machine on a 15" MBP.
- Nix version: 1.11.2
- Nixpkgs version: 16.03.1083.d745044

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17291
