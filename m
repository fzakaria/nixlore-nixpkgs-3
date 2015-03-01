From: "jcf" <jcf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gawk segfault
Date: Sun, 01 Mar 2015 19:50:44 +0000
Message-ID: <6554.c76626693@nixpkgs.nixlore.dev>
In-Reply-To: <6554@nixpkgs.nixlore.dev>
References: <6554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6554#issuecomment-76626693
X-GitHub-Login: jcf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying out the following massive hack now:

``` sh
sudo chmod -x /usr/bin/xcrun
```

**Update** got further, but unfortunately broke something later in the compilation process.

```
gcc: failed to exec xcrun /usr/bin/xcrun: Permission denied
You need to find a working C compiler.
Either (purchase and) install the C compiler supplied by your OS vendor,
or for a free C compiler try http://gcc.gnu.org/
I cannot continue any further, aborting.
builder for ‘/nix/store/5jkiymk9n9jamns9yc3qpyhb9r9wxv18-perl-5.20.1.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/8bqciagjqa1sd3i9ax76z3d5w9d671kq-openssl-1.0.1l.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/3qwkv3xxmrnm93wa4nbz1qh097zv5zxb-zlib-1.2.8’
killing process 23918
```
