From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Depending on a lisp package in lispPackages doesn't make the package's asd files available to ASDF
Date: Thu, 22 Feb 2018 16:50:58 +0000
Message-ID: <35306.c367744945@nixpkgs.nixlore.dev>
In-Reply-To: <35306@nixpkgs.nixlore.dev>
References: <35306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35306#issuecomment-367744945
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Frankly, Lisp support in Nixpkgs is quite immature, and your work has been a significant step forward.

(Thanks again for your efforts)

GCC is built as an unwrapped compiler, which is accessible as `gcc.cc` package, then wrapped with `wrapGCC` to obtain the top-level `cc`.

With GHC my understanding is that it is recommended to use `ghcWithPackages` expression that builds a package-set-specific wrappers.

Actually, the current clwrapper package has a property that makes little sense for many other languages: it is possible, although sometimes annoying, to write code that will handle lisp packages correctly on multiple Lisp implementations.
