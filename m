From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: add patch to use utf-8 when LANG is unset
Date: Fri, 10 May 2019 15:20:46 +0000
Message-ID: <61202.c491327245@nixpkgs.nixlore.dev>
In-Reply-To: <61202@nixpkgs.nixlore.dev>
References: <61202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61202#issuecomment-491327245
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I thought the plan's to put `LC_ALL=C.utf8` somewhere into stdenv without any patch like this.  Am I missing something?  _The issue of providing files for `C.utf8` applies to both, but it could simply be something like this in stdenv again:_
```bash
LOCALE_ARCHIVE=${pkgs.glibcLocales.override { locales = ["C.UTF-8/UTF-8"]; allLocales = false; }}
```
