From: "puppe" <puppe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud-client/owncloud-client/qtkeychain: Fix GNOME keyring integration
Date: Mon, 28 Oct 2019 08:59:21 +0000
Message-ID: <71874.c546852308@nixpkgs.nixlore.dev>
In-Reply-To: <71874@nixpkgs.nixlore.dev>
References: <71874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71874#issuecomment-546852308
X-GitHub-Login: puppe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lines that you quoted only are there so that no error messages are shown if libsecret isn't found. The really relevant change is this:

```diff
-  buildInputs = stdenv.lib.optional (!stdenv.isDarwin) [ libsecret ]
+  buildInputs = stdenv.lib.optionals useLibsecret [ libsecret ]
```

Note the use of stdenv.lib.optionals instead of stdenv.lib.optional. The same effect could have been achieved by the following change:

```diff
-  buildInputs = stdenv.lib.optional (!stdenv.isDarwin) [ libsecret ]
+  buildInputs = stdenv.lib.optional useLibsecret libsecret
```

To quote from my commit message:

> lib.lists.optional wraps its input in a list. Therefore, the argument to
> this function should usually not be a list because then the result is a
> nested list, which is, in most cases, not the desired output.
> lib.lists.optionals — note the ’s’ at the end — on the other hand does
> not wrap its input in a list.

_libsecret had never actually been used._ When it is used by default, some package builds break. psi-plus, for example:

```
…
[ 95%] Linking CXX executable ../psi/psi-plus
/nix/store/cg0k49h66nkdqx6ccwnqr0i4q0fnfznc-binutils-2.31.1/bin/ld: cannot find -lsecret-1
collect2: error: ld returned 1 exit status
make[2]: *** [src/CMakeFiles/psi-plus.dir/build.make:3639: psi/psi-plus] Error 1
make[1]: *** [CMakeFiles/Makefile2:379: src/CMakeFiles/psi-plus.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
…
```
