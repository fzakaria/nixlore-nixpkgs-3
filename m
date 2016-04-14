From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A sensible config.cache in our stdenv to speed up autoconf builds?
Date: Thu, 14 Apr 2016 13:24:13 +0000
Message-ID: <14586.c209939503@nixpkgs.nixlore.dev>
In-Reply-To: <14586@nixpkgs.nixlore.dev>
References: <14586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14586#issuecomment-209939503
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that there are no rules whatsoever how cache entries are constructed, i.e. everyone is free to choose pretty much any key and assign it pretty much any value as he or she pleases. This makes cache files inherently local to the project, i.e. you're likely to run into conflicts when copying a cache file from project `foo` into project `bar` and assume that both use the same cache values meaning the same thing. That is _probably_ true for cache entries created by standard Autoconf macros like `AC_PROG_CC` etc., but anything beyond that I would rather not rely on. So this raises the question of how effective can a shared `config.cache` be if all it contains are results from super elementary tests?
