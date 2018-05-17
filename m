From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lolcat clashes with travis
Date: Thu, 17 May 2018 14:18:07 +0000
Message-ID: <40674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40674
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

lolcat seems to clash with travis regarding a LICENSE.md.

### Steps to reproduce

```
$ nix-env -iA nixpkgs.travis
...
$ nix-env -iA nixpkgs.lolcat
installing 'lolcat-99.9.11'
building '/nix/store/7lzj3n3nxa2ghrkxx9ybjqvwv6sammw6-user-environment.drv'...
error: packages '/nix/store/h1lpzdg5gljg8gppr2l4h38k0iqlq5na-lolcat-99.9.11/lib/ruby/gems/2.4.0/gems/bundler-1.14.6/LICENSE.md' and '/nix/store/c7wraplc7mfnv1q4b2mrpaz1xcrhvpqs-shell-tools/lib/ruby/gems/2.4.0/gems/bundler-1.14.6/LICENSE.md' have the same priority 5; use 'nix-env --set-flag priority NUMBER INSTALLED_PKGNAME' to change the priority of one of the conflicting packages (0 being the highest priority)
builder for '/nix/store/7lzj3n3nxa2ghrkxx9ybjqvwv6sammw6-user-environment.drv' failed with exit code 1
error: build of '/nix/store/7lzj3n3nxa2ghrkxx9ybjqvwv6sammw6-user-environment.drv' failed
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.39, NixOS, 18.09pre139651.6db7f92cc2a (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-18.09pre139651.6db7f92cc2a"`
 - channels(delta): `"nixpkgs-18.09pre140004.425ff431aba"`
 - nixpkgs: `/home/delta/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40674
