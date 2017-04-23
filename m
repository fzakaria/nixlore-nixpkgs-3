From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: When fish is login shell `env: command not found` is printed on login
Date: Sun, 23 Apr 2017 08:25:31 +0000
Message-ID: <25141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25141
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
/nix/store/hi4j75r312lsjhpdln9p8blyixs59hbs-bash-4.4-p12/bin/bash: env: command not found
```

is printed out on every single login attempt over ssh or locally.

### Steps to reproduce

```
programs.fish.enable = true;
environment.systemPackages = [fish];
users.defaultUserShell = "/run/current-system/sw/bin/fish";
```

then

```
sudo login
```

## Technical details

* System: 17.09pre105622.f0fac3b578
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: 17.09pre105622.f0fac3b578

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25141
