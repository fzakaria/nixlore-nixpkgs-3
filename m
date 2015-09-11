From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Valid profile names for nixos-rebuild?
Date: Fri, 11 Sep 2015 15:16:59 +0000
Message-ID: <9800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9800
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nixos-rebuild boot -p foo
$ nixos-rebuild boot -p bar-12
$ nixos-rebuild boot -p baz-12.14
```

All of these create symlinks in /nix/var/nix/profiles/system-profiles (and they will be set as active it 'switch' is given), but only the first one gets added as a submenu in Grub.  Is it problematic to have profile names with `-[0-9]` in them?  Should they be strictly alphabetic?  If so, let's document this :).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9800
