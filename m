From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC panic on darwin when building the static library of packages that depend on packages that link with libc++
Date: Sun, 17 Feb 2019 04:43:38 +0000
Message-ID: <55848.c464416758@nixpkgs.nixlore.dev>
In-Reply-To: <55848@nixpkgs.nixlore.dev>
References: <55848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55848#issuecomment-464416758
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops sorry, just reading your replies.

I do think there is some special casing clang does with stdlib:

https://libcxx.llvm.org/docs/UsingLibcxx.html#getting-started

But can we just say that passing just ```-lc++``` is okay to be broken? I assume it had been broken before that commit? It looks like that’s what LLVM assumes and in general it’s easiest to just defer to upstream on these kind of things. Dealing with hacks, special casing, and custom library names doesn’t seem worth it to me.
