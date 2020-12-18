From: "teburd" <teburd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Closure size of musl C++ programs bloated due to location of libstdc++
Date: Fri, 18 Dec 2020 03:36:20 +0000
Message-ID: <75476.c747847473@nixpkgs.nixlore.dev>
In-Reply-To: <75476@nixpkgs.nixlore.dev>
References: <75476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75476#issuecomment-747847473
X-GitHub-Login: teburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking deeper, my issue seems to in reality be caused by the crossSystem based gcc-lib being the -debug variant, which is done because gcc doesn't strip cross compilers for some reason which is unclear to me.

The debug variant needs musl-dev, which needs bash, which needs the host libc from which that bash is built on (could be musl if pkgsMusl is used potentially). In all cases this is, I think, unwanted direct dependencies which in all likelihood don't need to exist. Just because the debug symbols are there doesn't mean the resulting closure should directly require the package with the derivation with the headers in there?

Is there some sane way to exclude forcefully some dependencies from carrying forward?
