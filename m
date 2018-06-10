From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtile: locale.Error: unsupported locale setting
Date: Sun, 10 Jun 2018 08:57:24 +0000
Message-ID: <41784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41784
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have qtile 0.11.1 pulled in via the unstable channel at the commit seen below in the technical details section. It throws the following error on my system:
```
$ qtile --version
Traceback (most recent call last):
  File "/nix/store/0rhv2icj7zfbccd8wjma6m5lql5wk6ds-qtile-0.10.7/bin/..qtile-wrapped-wrapped", line 8, in <module>
    from libqtile.scripts.qtile import main
  File "/nix/store/0rhv2icj7zfbccd8wjma6m5lql5wk6ds-qtile-0.10.7/lib/python2.7/site-packages/libqtile/scripts/qtile.py", line 30, in <module>
    locale.setlocale(locale.LC_ALL, locale.getdefaultlocale())
  File "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/lib/python2.7/locale.py", line 581, in setlocale
    return _setlocale(category, locale)
locale.Error: unsupported locale setting
```
In my system configuration I have
```nix
  i18n = {
    consoleFont = "lat9w-16";
    defaultLocale = "en_US.UTF-8";
  };
```
set.

### Steps to reproduce

1. set the locales as described above
2. install qtile from the unstable channel described below
3. attempt to run qtile

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.13, NixOS, 18.03.132628.a381b789984 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1pre6148_a4aac7f`
 - channels(root): `"nixos-18.03.132628.a381b789984, nixos-unstable-18.09pre140958.696c6bed4e8"`
 - channels(steveej): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

### EDIT: I just noticed the above was produced with qtile 0.10.7 due to a typo in the overrides
```
(...)
      gitpkgs = import /home/steveej/src/github/NixOS/nixpkgs {};
(...)
    packageOverrides = pkgs: with pkgs; {
      qtile = gitpkgs.qtile;
(...)
```
The fork point of my local repository is currently: 9292bdba6c5bbe49d97b3737b4fbff42d28256ea which is before the version bump of qtile which I had suspected to be the culprit.

So my actual question is, if it's not the recent version bump of qtile, what else could be breaking this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41784
