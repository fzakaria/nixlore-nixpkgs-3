From: "mitchty" <mitchty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: statically linked GHC libraries on darwin still depend on haskell libraries
Date: Wed, 28 Dec 2016 19:53:11 +0000
Message-ID: <21200.c269531259@nixpkgs.nixlore.dev>
In-Reply-To: <21200@nixpkgs.nixlore.dev>
References: <21200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21200#issuecomment-269531259
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a note, this causes ghc bug 12479 where the OS X sierra linker no longer accepts mach o binaries with greater than 32k of linked libraries to run:

```
$ stack new whatever
dyld: malformed mach-o: load commands size (40960) > 32768
```

If you run otool on the binary and add up the path lengths for each library, it adds up to the 40960 length. Its likely this will also affect any other haskell binary on sierra that uses a lot of libraries.

```
$ otool -l $(which stack) | grep cmdsize | awk '{print $2}' | paste -s -d+ - | bc
40960
```
