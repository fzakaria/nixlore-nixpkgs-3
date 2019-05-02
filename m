From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sublimetext3 fails to run
Date: Thu, 02 May 2019 21:39:50 +0000
Message-ID: <60807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60807
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `sublime3` executable fails soon after startup with messages about symbols and libraries it cannot load.

However, these are libraries loaded with `dlopen` because it is able to output some text when run with `--version`.

Using `git bisect` shows that it broke starting with commit 90f3a237eb51d7e3173f1502d468e99ff777d1b9 and this change seems to be interfering with Sublime's use of `dlopen`.

### Steps to reproduce

```shellsession
$ sublime --version
Unable to load cairo_clip from libcairo.so
...
Unable to load pango_font_description_free from libpango-1.0.so
...
Unable to load g_file_new_for_uri from libgio-2.0.so
Sublime Text Build 3200
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.114, NixOS, 19.09pre178233.85d160e24b1 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre178233.85d160e24b1"`
 - channels($USER): `"nixpkgs-19.09pre178250.c2ac3f9f013"`
 - nixpkgs: `~/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60807
