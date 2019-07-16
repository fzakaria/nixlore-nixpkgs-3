From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2: backport fix for pyc race condition, part 2
Date: Tue, 16 Jul 2019 21:12:00 +0000
Message-ID: <64900.c511989205@nixpkgs.nixlore.dev>
In-Reply-To: <64900@nixpkgs.nixlore.dev>
References: <64900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64900#issuecomment-511989205
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hehe, actually the bug that I described is present in Python [right now](https://github.com/python/cpython/blob/cd6e83b/Lib/importlib/_bootstrap_external.py#L131) but in a very light form - because `id()` is used the chance of this actually happening is pretty slim. Because `rename()` works differently on POSIX and Windows simply moving `rename` into `with` block wouldn't work for Windows here I think, so it's not that simple to fix. I'll report it but don't think it's nearly serious enough to fix it by ourselves given `id()` is 64-bit address of an object so the chances of a clash actually happening in such conditions are pretty slim.
