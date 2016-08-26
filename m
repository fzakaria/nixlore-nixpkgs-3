From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install of python3.5-jupyter-1.0.0 fails on mac
Date: Fri, 26 Aug 2016 17:42:55 +0000
Message-ID: <17902.c242802284@nixpkgs.nixlore.dev>
In-Reply-To: <17902@nixpkgs.nixlore.dev>
References: <17902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17902#issuecomment-242802284
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding both `which` and `ncurses` to `pygobject3` leads to a working configurePhase. However the buildPhase fails with:

```
test -L libregress.dylib || ln -s .libs/libregress.dylib libregress.dylib
  CC       testhelper_la-testhelpermodule.lo
  CC       testhelper_la-test-floating.lo
  CC       testhelper_la-test-thread.lo
  CC       testhelper_la-test-unknown.lo
  GEN      testhelper.la
clang-3.7: warning: argument unused during compilation: '-pthread'
ld: -stack_size option can only be used when linking a main executable
```

This is again because of the `python3-config --ldflags`:

```
-lpython3.5m -ldl -lncurses -framework CoreFoundation -Wl,-stack_size,1000000 -framework CoreFoundation
```

It seems usually python is not configured with `"-Wl,-stack_size,1000000"` and so the pygobject builder chokes once again.

The 2.7 version does not have this either:

```
$ python2.7-config --ldflags
-lpython2.7 -ldl -framework CoreFoundation

$ python3.5-config --ldflags
-lpython3.5m -ldl -lncurses -framework CoreFoundation -Wl,-stack_size,1000000 -framework CoreFoundatio
```

And as a reference the `homebrew` version of python3.5:

```
$ python3.5-config --ldflags
-L/usr/local/Cellar/python3/3.5.2_1/Frameworks/Python.framework/Versions/3.5/lib/python3.5/config-3.5m -lpython3.5m -ldl -framework CoreFoundation
```
