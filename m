From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: Strip bonus libraries
Date: Fri, 27 Mar 2026 18:28:53 +0000
Message-ID: <37056.c4144469886@nixpkgs.nixlore.dev>
In-Reply-To: <37056@nixpkgs.nixlore.dev>
References: <37056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37056#issuecomment-4144469886
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixpkgs master I get the following result using Matthew's snippet:

```
$ nix-shell -I nixpkgs=$(pwd) -p stdenv.cc --run 'cc -lm -liconv -lintl -lpthread -linfo -lcurses -lresolv -lrt -lcrypt -lxnet -ldl -lutil'
/nix/store/rfp8lhk4dl9syfn64rwb3h3c73426p08-binutils-2.44/bin/ld: cannot find -liconv: No such file or directory
/nix/store/rfp8lhk4dl9syfn64rwb3h3c73426p08-binutils-2.44/bin/ld: cannot find -lintl: No such file or directory
/nix/store/rfp8lhk4dl9syfn64rwb3h3c73426p08-binutils-2.44/bin/ld: cannot find -linfo: No such file or directory
/nix/store/rfp8lhk4dl9syfn64rwb3h3c73426p08-binutils-2.44/bin/ld: cannot find -lcurses: No such file or directory
/nix/store/rfp8lhk4dl9syfn64rwb3h3c73426p08-binutils-2.44/bin/ld: cannot find -lcrypt: No such file or directory
/nix/store/rfp8lhk4dl9syfn64rwb3h3c73426p08-binutils-2.44/bin/ld: cannot find -lxnet: No such file or directory
collect2: error: ld returned 1 exit status
```

So to me it looks like most of this got resolved. Most of the remaining stuff is also in musl as `.a` (all actual functions are in `libc.so` itself there AFAIU).

Now what's left is

* `libmvec.so` which is automatically linked in when doing `-lm`, so same behavior as if there's only a `libm.so`:

> The library libmvec.so is linked in as needed when using -lm, no need to specify -lmvec explicitly. 

* `libmemusage.so` which is only supposed to be used via LD_PRELOAD IIUC.

* `libanl.so` seems to also be merged into `libc.so`.

*  `libBrokenLocale.so`: not sure I understand what this is supposed to be doing specifically, but according to https://sourceware.org/legacy-ml/libc-help/2020-01/msg00018.html it's something rarely used , most likely in conjunction with LD_PRELOAD, so also negligible.

* NSS is dlopened by default: https://sourceware.org/glibc/wiki/FAQ#Even_statically_linked_programs_need_some_shared_libraries_which_is_not_acceptable_for_me.__What_can_I_do.3F. You could change that, but we do not build glibc in any case with `--enable-static-nss`, so this isn't supposed to be linked in the first place.

So I don't see any libraries left matching the original problem description of dynamic libraries being available to link when glibc is available vs not when another libc is available. Closing.
