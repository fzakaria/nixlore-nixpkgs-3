From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Replace Bazaar with Breezy
Date: Fri, 21 Feb 2020 16:18:43 +0000
Message-ID: <80740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80740
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Issue description**
[Bazaar](http://wiki.bazaar.canonical.com/Download) is in maintenance mode and stuck at python 2.7, which is now officially unsupported.
A fork called [Breezy](https://www.breezy-vcs.org/), which is backward compatible and supports python 3, has been available for a while and should replace it.

**Possible course of action**

1. Package Breezy in nixpkgs
2. Alias `bazaar` to `breezy` and test dependent packages
3. Replace `bazaar` with `breezy` for working packages
4. Remove `bazaar` and broken packages (20.09)

**Affected packaged**
- fetchbzr ✓
- qarte ✓
- reposurgeon (broken on master)
- cvs2svn ✓
- ikiwiki ✓
- **nix-prefetch-scripts** ✓
- vcstool ✓
- flatpak-builder ✓
- **hydra** ✓
- ~PyLD~
- ~powerline~
- gsettings-qt ✓
- ~libftdi~
- ~pmount~
- ~mod_dnssd~

**Affected NixOS modules**
- redmine (broken on master #80061)

---

✓: works with breezy
✗: doesn't work
~--~: false positive

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80740
