From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openexr fails to build on Mac OS X since e5e31593cebf0322fff2badcb8f85eb2cd40da74
Date: Mon, 27 Apr 2020 16:32:40 +0000
Message-ID: <86134.c620095628@nixpkgs.nixlore.dev>
In-Reply-To: <86134@nixpkgs.nixlore.dev>
References: <86134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86134#issuecomment-620095628
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something seems to be mangling the library names incorrectly?

The ilmbase package contains:

```
libHalf-2_4.24.dylib      libIex-2_4.24.dylib       libIexMath-2_4.24.dylib   libIlmThread-2_4.24.dylib libImath-2_4.24.dylib
libHalf.dylib             libIex.dylib              libIexMath.dylib          libIlmThread.dylib        libImath.dylib
libHalf.la                libIex.la                 libIexMath.la             libIlmThread.la           libImath.la
```

Notice the periods.
