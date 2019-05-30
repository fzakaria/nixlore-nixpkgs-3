From: "stephane-rolland" <stephane-rolland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Thu, 30 May 2019 21:35:25 +0000
Message-ID: <29661.c497494638@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-497494638
X-GitHub-Login: stephane-rolland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl you are totally right. When provoking a segfault feeding cling with `#include <iostream>;`, the stacktrace displays function calls to a clang library, not calling the clang process.

`$ ar -t ..../lib/libclangParse.a` exposes `Parser.cpp.o` which extremely likely defines the `clang::Parser::ParseTopLevelDecl` function seen in the stacktrace.

So I now tend to think like you that wrapping the compiler will not help.
