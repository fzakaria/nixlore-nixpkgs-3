From: "stephane-rolland" <stephane-rolland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Sat, 01 Jun 2019 19:35:48 +0000
Message-ID: <29661.c497971993@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-497971993
X-GitHub-Login: stephane-rolland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thomasjm It helps!

Notice: I have had to add the line `nativeBuildInputs = [ pkgs.makeWrapper]` to your file otherwise the call to `wrapProgram` was failing because unrecognized during the install phase.

`cling` behaves a little better: it starts without error messages.

However it still emits errors or crashes on segfault for code like
`#include <functional>` or
```
#include <iostream>
void test () { std::cout << "hello" << std::endl; };
```
Also I wanted to check what/whether`wrapProgram` was adding flags at runtime: but `$ export NIX_DEBUG=1` or higher then invoking `cling` does not show any flag that would be added by nix when launching cling.
