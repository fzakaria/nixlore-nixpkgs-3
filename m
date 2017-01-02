From: "Abdillah" <Abdillah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Subsequent nixos-rebuild switch fails on wrongly modified nix.conf
Date: Mon, 02 Jan 2017 00:43:39 +0000
Message-ID: <21576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21576
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If `nix.conf` wrongly modified (syntax error, wrong value, etc) from `/etc/nixos/configuration.nix`, then the only way to revert is reboot and choose prior generation.

Do we need to prevent this before it's occurrence?

### Steps to reproduce
[Warning] Do not actually try this at home.
1. Change `/etc/nixos/configuration.nix` to include a wrong syntax, mine was (with additional semicolon)
```
nix.extraOptions = ''
    auto-optimise-store = true;
  '';
```
2. Cast `sudo nixos-rebuild switch`.
3. From now on, all nix command will complain about
```
error: configuration option ‘auto-optimise-store’ should be either ‘true’ or ‘false’, not ‘true;’
```

## Technical details
```
$ nixos-version                                                                                                                                                                   
16.09.1368.435b5f8 (Flounder)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21576
