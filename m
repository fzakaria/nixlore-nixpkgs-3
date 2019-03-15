From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Locales broken on FHSUserEnv
Date: Fri, 15 Mar 2019 22:01:24 +0000
Message-ID: <56347.c473454870@nixpkgs.nixlore.dev>
In-Reply-To: <56347@nixpkgs.nixlore.dev>
References: <56347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56347#issuecomment-473454870
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a similiar issue with `python3` that might have the same cause. It still happens on the current   [`nixos-unstable-small` (eb2a26f5c61)](https://github.com/NixOS/nixpkgs/commit/eb2a26f5c61) channel.

It can be reproduced as follows:

1. Create a file `locale-test-python.nix` with the following content:
```
{ pkgs ? import <nixpkgs> {} }:

(
  pkgs.buildFHSUserEnv {
    name = "test";
    targetPkgs = pkgs: (
      with pkgs; [
        bash
        python3
        glibcLocales
      ]
    );
  }
).env
```
2. Run `nix-shell locale-test-python.nix`
3. Run `python3 -c 'import locale; locale.setlocale(locale.LC_ALL, "en_US.UTF-8")'`

This will generate the following error:
```
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/gbwx5sc4w0i0ipnmsa0nsk88svs983vl-python3-3.7.2/lib/python3.7/locale.py", line 604, in setlocale
    return _setlocale(category, locale)
locale.Error: unsupported locale setting
```
What I noticed is that setting the locale to `C.UTF-8` also works.
3. Run `python3 -c 'import locale; locale.setlocale(locale.LC_ALL, "C.UTF-8")'`

Doing the same in `nix-shell -p python3` works and runs without error.
