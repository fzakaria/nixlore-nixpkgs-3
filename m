From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document locale issues
Date: Thu, 24 May 2018 19:24:54 +0000
Message-ID: <6878.c391830564@nixpkgs.nixlore.dev>
In-Reply-To: <6878@nixpkgs.nixlore.dev>
References: <6878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6878#issuecomment-391830564
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't only Python issue. For example, I couldn't start `rofi`:
```
$ rofi
(process:25550): Rofi-WARNING **: 22:19:58.198: Failed to set locale.
```
My locales archive is there and all good
```
$ ls -lh $LOCALE_ARCHIVE 
-r--r--r-- 1 root root 109M Jan  1  1970 /run/current-system/sw/lib/locale/locale-archive
```
But somehow it's bad! When I do
```
$ export LOCALE_ARCHIVE=$(nix-build '<nixpkgs>' -A glibcLocales)/lib/locale/locale-archive
$ ls -lh $LOCALES_ARCHIVE 
-r--r--r-- 1 root root 122M Jan  1  1970 /nix/store/8kw71xqs5bz6s68dylv6y13082zn0023-glibc-locales-2.27/lib/locale/locale-archive
```
`rofi` now works.

EDIT: so it's because my `rofi` (installed via separate channel) uses glibc-2.27, but system uses glibc-2.26
