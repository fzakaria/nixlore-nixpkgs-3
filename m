From: "rrnewton" <rrnewton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] racket: add libreadline to ffi libs - enables xrepl.
Date: Mon, 24 Nov 2014 19:03:15 +0000
Message-ID: <5115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5115
X-GitHub-Login: rrnewton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Racket derivation already includes a bunch of extra libs in the `ffiSharedLibs` field.  However, `libreadline` was missing.  This adds it.  A test of whether this works is the following:
```
$ racket
Welcome to Racket v6.1.1.
-> (require xrepl)
->
```
If that succeeds without warning or error, you have readline loaded.  Alternatively:
```
$ racket
Welcome to Racket v6.1.1.
-> (require ffi/unsafe)
-> (ffi-lib "libreadline.so")
#<ffi-lib>
```
Note that this patch was built not against head, but against the last working copy of Racket.  Because [Racket 6.1.1 recently started failing its builds](http://hydra.nixos.org/build/16967627).  (cc @samth)  However, as a patch against the last working rev (557a3c92e3cb5f81e9), the readline support worked fine for me.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5115
base-commit: 4e46e4cb593812d5a2885141cdd1d5a2113585d7
