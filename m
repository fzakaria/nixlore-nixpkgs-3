From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC 7.4.x & 7.6.x & possibly older are broken wrt static compilation
Date: Fri, 11 Jan 2013 14:25:06 +0000
Message-ID: <249.c12146024@nixpkgs.nixlore.dev>
In-Reply-To: <249@nixpkgs.nixlore.dev>
References: <249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249#issuecomment-12146024
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't compile a static library version of libgmp by default. `libgmp.a` does not exist:

```
$ nix-env -p /tmp/libgmp -iA gmp
installing `gmp-5.0.5'
$ ls -lh /tmp/libgmp/lib/
total 548K
-r-xr-xr-x 2 root nixbld  949 Jan  1  1970 libgmp.la
lrwxrwxrwx 5 root root     16 Dec  5 11:11 libgmp.so -> libgmp.so.10.0.5
lrwxrwxrwx 5 root root     16 Dec  5 11:11 libgmp.so.10 -> libgmp.so.10.0.5
-r-xr-xr-x 2 root nixbld 511K Jan  1  1970 libgmp.so.10.0.5
-r-xr-xr-x 2 root nixbld 1.1K Jan  1  1970 libgmpxx.la
lrwxrwxrwx 5 root root     17 Dec  5 11:11 libgmpxx.so -> libgmpxx.so.4.2.5
lrwxrwxrwx 5 root root     17 Dec  5 11:11 libgmpxx.so.4 -> libgmpxx.so.4.2.5
-r-xr-xr-x 2 root nixbld  21K Jan  1  1970 libgmpxx.so.4.2.5
```

This means that (without some additional effort) it's impossible to link gmp statically into _any_ program; i.e. the issue is not specific to GHC. Note that `-static` still works fine, though. That (GHC-specific) flag instructs the compiler to link its Haskell libraries statically, which is the default behavior in GHC 7.x anyway.
