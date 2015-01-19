From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable experimental for gst-plugins-good
Date: Mon, 19 Jan 2015 09:41:51 +0000
Message-ID: <5840.c70467362@nixpkgs.nixlore.dev>
In-Reply-To: <5840@nixpkgs.nixlore.dev>
References: <5840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5840#issuecomment-70467362
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another cc fail in travis:

```
checking for XShmAttach in -lXext... creating build/lib.linux-x86_64-2.7
cc -pthread -shared -lgcc_s build/temp.linux-x86_64-2.7/swig/pycdio_wrap.o -L/nix/store/j3sq8p7bp62w4sqqf3wrlfsj771p0qrx-libcdio-0.93/lib -L/nix/store/l8rhnzq9yxqhv3il4kmzqhkx8q06jzgv-python-2.7.9/lib -R/nix/store/j3sq8p7bp62w4sqqf3wrlfsj771p0qrx-libcdio-0.93/lib -lcdio -lm -lpython2.7 -o build/lib.linux-x86_64-2.7/_pycdio.so
gcc: error: unrecognized command line option '-R'
error: command 'cc' failed with exit status 1
builder for ‘/nix/store/l4aw0r9j98ipg9y8jjdiiw90lx90rxc6-python2.7-pycdio-0.20.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/vrah0awqw68fqxp08vqbbq5pbrmpzh98-morituri-0.2.3.drv’: 1 dependencies couldn't be built
```

Who is responsible for the gcc->cc change? @shlevy  any idea?
