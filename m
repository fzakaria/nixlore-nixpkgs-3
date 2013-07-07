From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk doesn't compile on stdenv-updates
Date: Sun, 07 Jul 2013 20:41:43 +0000
Message-ID: <707.c20577151@nixpkgs.nixlore.dev>
In-Reply-To: <707@nixpkgs.nixlore.dev>
References: <707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/707#issuecomment-20577151
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the point the -ljvm error occurs, libjvm.so is a symlink to itself.

Looking earlier in the build log (searched for "-o libjvm") I found:

```
Linking vm...
/nix/store/zlkc3mnixmkjccq841i5ir7cl4l780hi-binutils-2.23.1/bin/ld: cannot find -lstdc++
collect2: error: ld returned 1 exit status
ln: failed to access 'libjvm.so.1': Too many levels of symbolic links
[qmake[6]: stat: libjvm.so: Too many levels of symbolic links
```

Not sure why the build didn't stop then, but that's another matter.  Now to figure out what happend to libstdc++...

Full build log at 637e799:  https://gist.github.com/falsifian/da42fdf6d7aae2f6dbdf/raw/526c4f7df67a6694dd460a6e5f483bbdffb1aa23/full+build+log+for+openjdk+at+637e799e
