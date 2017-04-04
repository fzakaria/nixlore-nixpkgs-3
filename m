From: "ag91" <ag91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [nix Mac OS X Sierra 10.12.4] mu-0.9.18 cannot install due to pmccabe-2.6 error
Date: Tue, 04 Apr 2017 20:38:32 +0000
Message-ID: <24636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24636
X-GitHub-Login: ag91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Hello,

Huge thanks for contributing to nix! I am trying to use this great package manager with a Mac, and I am having some issues trying to install my favourite email client. 

### Steps to reproduce

When I try to install mu with nix-env -I mu, I get the following error:
```
installing ‘mu-0.9.18’
error: Package ‘pmccabe-2.6’ in ‘/nix/store/p95wisxzddaqm41921jg1x9imwfai5jv-nixpkgs-17.09pre104948.c34db6e419/nixpkgs/pkgs/development/tools/misc/pmccabe/default.nix:25’ is not supported on ‘x86_64-darwin’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

(use ‘--show-trace’ to show detailed location information)
```

## Technical details

I checked the pmccabe derivation, and it has indeed a constraint on the platform: platforms = platforms.linux;.
Any way this derivation can work on Mac OS X x64?
Thanks,

Andrea

* System: Mac OS X Sierra 10.12.4
* Nix version: 1.11.8
* Nixpkgs version: 17.09pre104948.c34db6e419

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24636
