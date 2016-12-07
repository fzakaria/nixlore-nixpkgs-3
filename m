From: "denisshevchenko" <denisshevchenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vte and vte-ng collision
Date: Wed, 07 Dec 2016 18:31:22 +0000
Message-ID: <20979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20979
X-GitHub-Login: denisshevchenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to install `gnome3` just after minimal installation (I used `Minimal installation CD, 64-bit Intel/AMD`). I do (from non-root user):

```
# nix-env -iA nixos.gnome3
```

After long installation I see an error, during building `user-environment`. The problem is a collision between `vte-ng-0.42.4.a/etc/profile.d/vte.sh` and `vte-0.36.3/etc/profile.d/vte.sh`.

How should I set `priority` **correctly** to solve this collision?

### Steps to reproduce

Every time after `nix-env -iA nixos.gnome3` I see the same error message.

## Technical details

* System: NixOS 16.09.1217.0016d36
* Nix version: 1.11.4
* Nixpkgs version: "16.09.1217.0016d36"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20979
