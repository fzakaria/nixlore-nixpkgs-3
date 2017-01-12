From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell --pure: non-POSIX locales do not work (by default)
Date: Thu, 12 Jan 2017 07:50:59 +0000
Message-ID: <21820.c272098793@nixpkgs.nixlore.dev>
In-Reply-To: <21820@nixpkgs.nixlore.dev>
References: <21820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21820#issuecomment-272098793
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having explored a bit more why nixos works i've found this glibc patch:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/glibc/nix-locale-archive.patch
```
[sf@nixos:~]$ echo $LOCALE_ARCHIVE
/run/current-system/sw/lib/locale/locale-archive
```

Basically it provides the following lookup order:

- first `env:LOCALE_ARCHIVE_2_11`
- then `env:LOCALE_ARCHIVE`
- then `file:/nix/store/m71...155f-glibc-2.24/lib/locale/locale-archive`

Thus I have my first workaround:
```
LOCALE_ARCHIVE=$HOME/.nix-profile/lib/locale/locale-archive
```
Is it intended search order though?

Suppose user will happen to have 2 binaries in env with different glibc versions: 2.11 and 2.24 without glibcLocales depend. There is no single correct LOCALE_ARCHIVE value.

To make things more robust it would make sense have a fallback-only env override. Say, in following order:

- first `env:LOCALE_ARCHIVE_2_11`
- then `env:LOCALE_ARCHIVE`
- then `file:/nix/store/m71...155f-glibc-2.24/lib/locale/locale-archive`
- [PROPOSED] then `env:LOCALE_ARCHIVE_FALLBACK`

Then it would be safer to set only `env:LOCALE_ARCHIVE_FALLBACK` for packages that omit glibcLocales dependency.

Thus my suggestions:

- extend installation doc (https://nixos.org/nixpkgs/manual/) to cover LOCALE_ARCHIVE envvar
- add low-priority LOCALE_ARCHIVE_FALLBACK envvar to glibc patch: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/glibc/nix-locale-archive.patch

WDYT?
