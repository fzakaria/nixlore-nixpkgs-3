From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.gdal broken on x86_64-darwin
Date: Tue, 25 Jul 2017 01:57:23 +0000
Message-ID: <18194.c317605985@nixpkgs.nixlore.dev>
In-Reply-To: <18194@nixpkgs.nixlore.dev>
References: <18194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18194#issuecomment-317605985
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siddharthist it looks like an impurity to me. I see in your configure script output, you have this suspicious line:

```
checking for Expat XML Parser headers in /usr/include... found
```

You can then see it passing `-I/usr/include` into all subsequent compiler invocations, which has the effect of bringing a bunch of system headers (often incompatible with the Nix ones as you're seeing) into scope.

It may not be obvious to you (based on your `clang --version` above), but Nix makes a point of using almost nothing from the host system. That includes system headers, Xcode, the macOS command-line tools, or much else you can think of. We have our own toolchain, headers, libraries, and so on.

For a while we had a working sandbox system on macOS that automatically isolated all builds from the tempting impurities of `/usr` but that broke and nobody's had time to fix it, so for now we generally do our best to encourage packages not to look outside the Nix store, but sometimes they'll try to be clever and poke where we don't want them to. The solution is generally to tell them explicitly where to find the thing they're looking for (e.g., in your case, perhaps passing a `--without-expat` to `configure`) to stop them from poking where they shouldn't.
