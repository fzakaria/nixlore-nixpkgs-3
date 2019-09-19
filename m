From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmlsec: add library path to lt_dladdsearchdir
Date: Thu, 19 Sep 2019 12:42:43 +0000
Message-ID: <68488.c533113013@nixpkgs.nixlore.dev>
In-Reply-To: <68488@nixpkgs.nixlore.dev>
References: <68488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68488#issuecomment-533113013
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modifying the `RPATH` didn't work for me.

The xmlsec crypto libraries aren't linked dynamically, but get loaded with `lt_dlopenext`. This function uses either a libtool integrated loader, which can be influenced via `lt_dladdsearchdir`, `LD_LIBRARY_PATH` and `LTDL_LIBRARY_PATH` or it uses `dlopen` which can be influenced via `LD_LIBRARY_PATH` and the ``RPATH`` of the library that calls `dlopen`, which is `libltdl.so` in this case.

I tested the `dlopen` variant by appending `$out/lib` to the `libxmlsec1.so` library `RPATH` and `strace`ing the `xmlsec1` binary (without `wrapProgram "$out/bin/xmlsec1"`), which already includes `$out/lib` in it's `RPATH`. (strace log: https://pastebin.com/2ZBVWWbK)

It only tries to load `libxmlsec1-openssl.so` from `/nix/store/xxx-glibc-2.27/lib/` (except the sane path, which is my `LD_LIBRARY_PATH`), which is the only `RPATH` entry of `libltdl.so`.
So `dlopen` and `RPATH` don't work together when used in a library.

These are the only options I could find so far.
