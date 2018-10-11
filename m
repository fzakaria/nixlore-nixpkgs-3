From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git executables are missing PERL5LIB
Date: Thu, 11 Oct 2018 08:50:53 +0000
Message-ID: <48199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48199
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I found an issue while cloning repos, which was caused by `git-credential-netrc` not finding the `Git.pm` library.
Setting `PERL5LIB = "${git.outPath}/lib/perl5/site_perl/5.28.0"` in nix-shell fixed it.

### Steps to reproduce

`/nix/store/9gv8d1866f3xhr9d5p3zmp25xicic8rg-git-2.19.1/bin/ -f ~/.netrc example`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 18.09.776.6a3f5bcb061 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09.776.6a3f5bcb061, nixpkgs-unstable-19.03pre154584.c65da8b5111"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48199
