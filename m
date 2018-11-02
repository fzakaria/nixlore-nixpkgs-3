From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Theano stopped working: attempts to use a wrapped linker at runtime
Date: Fri, 02 Nov 2018 17:49:31 +0000
Message-ID: <45463.c435458417@nixpkgs.nixlore.dev>
In-Reply-To: <45463@nixpkgs.nixlore.dev>
References: <45463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45463#issuecomment-435458417
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tip! I checked and actually theano derivation from old `nixos-17.09` works just fine. The one from unstable does not build (`libgpuarray`) so I cannot check what goes on with it. The key point (as discussed in the original post) is that I have a feeling that the `theano` derivation was initially specifically made not to use wrapped linker and later this was broken. I am not sure if this is indeed the case though.

The version I am having problems with is the one I am using from nix-shell. I am not quite sure what the exact version since theano lib is stored directly in `/nix/store/XXX-env` and I do not see any version info there. Python symlinks to
```
libpython3.6m.so -> /nix/store/p9x1rhy513pxdp34x07hrdrqdjlvszqi-python3-3.6.6/lib/libpython3.6m.so*
```
On this machine I am using `home/ilya` was always a symlink to `/raid/data1/home/ilya/.theano`.

When `$HOME` is set to `/home/ilya` I get this
```py
Python 3.6.6 (default, Jun 27 2018, 05:47:41)
[GCC 7.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import theano
...
Exception: Compilation failed (return status=1): impure path `/raid/data1/home/ilya/.theano/compiledir_Linux-3.10-el7.x86_64-x86_64-with-centos-7.5.1804-Core--3.6.6-64/lazylinker_ext/lazylinker_ext.so' used in link. collect2: error: ld returned 1 exit status.
```

If I set it to the real location theano attempts to link something in `/run/user` and also fails
```py
>>> import os
>>> os.environ['HOME']
'/raid/data1/home/ilya'
>>> import theano
...
Exception: Compilation failed (return status=1): impure path `/run/user/1063/cc6ZDuUm.o' used in link. collect2: error: ld returned 1 exit status.
```
