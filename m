From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: add patch to use utf-8 when LANG is unset
Date: Wed, 15 May 2019 16:29:30 +0000
Message-ID: <61202.c492727251@nixpkgs.nixlore.dev>
In-Reply-To: <61202@nixpkgs.nixlore.dev>
References: <61202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61202#issuecomment-492727251
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a bunch more glibcLocales usages we should be able to get rid of with this. Especially python packages where this seems to be needed a lot. Except in very special places, glibcLocales shouldn't be a dependency of any packages at all. The one exception I have found is if the test suite hardcodes LC_ALL=en_US.utf-8 internally. This shouldn't be done in general, but might make sense if your test suite specifically depends on some locale.

https://github.com/NixOS/nixpkgs/search?q=glibcLocales
