From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-shell --pure: non-POSIX locales do not work (by default)
Date: Wed, 11 Jan 2017 22:47:59 +0000
Message-ID: <21820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21820
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## TL;DR: glibcLocales seems to be required for many packages on nix to make localisation work at all

How to add them the nix way?

## Issue description

Many nixpkgs lack glibcLocales dependency and as a result are subtly broken
in non-POSIX locale support. It looks like NixOS itself somehow avoids it but
not in sandbox (and not in nix on other OSes).

### Steps to reproduce

I am happy user of ru_RU locale. Let's see how it should work first (nixos):

```
# good
$ LANG=ru_RU.UTF-8 date
Чт янв 12 01:28:17 +03 2017
```

Now how to break it in sandbox:

```
# bad
[sf@nixos:~]$ nix-shell --pure -p coreutils
[nix-shell:~]$ LANG=ru_RU.UTF-8 date
Thu Jan 12 01:31:22 +03 2017
```

And fix back:

```
# good again
[sf@nixos:~]$ nix-shell --pure -p coreutils -p glibcLocales
[nix-shell:~]$ LANG=ru_RU.UTF-8 date
Чт янв 12 01:32:11 +03 2017
```

The problem happens in other packages and tools: glibc, mc
```
# glibc's own 'locale -a' binary does not see any locales except C and POSIX onless glibcLocales is loaded.
[sf@nixos:~]$ nix-shell --pure -p glibc --command 'locale -a | wc -l'
2
```

Similar problem happens in nix installed on Gentoo where I did not find away
to teach 'date' how russian locale at all:

```
sf@siarheit-glaptop ~/git/nixpkgs $ LANG=ru_RU.UTF-8 date
Thu Jan 12 01:37:32 +03 2017
```

Nothing helps. Most desperate attempt was:
```
$ nix-env -iA nixpkgs.coreutils nixpkgs.glibcLocales

replacing old ‘coreutils-8.26’
installing ‘coreutils-8.26’
installing ‘glibc-locales-2.24’
building path(s) ‘/nix/store/83c0mlhpml6jbwhbllx85m6lys773y15-user-environment’
created 898 symlinks in user environment
sf@siarheit-glaptop ~/git/nixpkgs $ LANG=ru_RU.UTF-8 date
Thu Jan 12 01:44:04 +03 2017
```

I roughly understand why it does not work. My real question is: how to make most tools to see locales?
AFAIU the proper way is to add (optional?) glibcLocales dependency into all the packages:
glibc (for locale), coreutils (for date), mc (for charset collation so editor would be able to work with non-ascii).

## Technical details

* System: NixOS or Gentoo + nixpkgs 
* Nix version: nix-env (Nix) 1.11.5
* Nixpkgs version: "17.03pre98686.f88e2fb"

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21820
