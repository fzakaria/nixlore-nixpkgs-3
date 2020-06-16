From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 84: python-2.7.18: 4 advisories
Date: Tue, 16 Jun 2020 08:21:16 +0000
Message-ID: <88384.c644613098@nixpkgs.nixlore.dev>
In-Reply-To: <88384@nixpkgs.nixlore.dev>
References: <88384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88384#issuecomment-644613098
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What we see here is for some part not a problem specific to NixOS, but one of the Python community at large. Even 10+ years after the initial release of Python 3, there is still a lot of Python 2 stuff floating around that seems not to get migrated to Python 3.

This problem is too large to be solved entirely inside NixOS. What we could do is this:

- Change the `python` alias so that anyone gets Python 3 by default
- Deprecate or remove packages which are still incompatible with Python ~~2~~3 after a while

A first step for 20.09 would be to change the default alias, move as many packages as possible to Python 3 and issue a warning for the remaining ones.
