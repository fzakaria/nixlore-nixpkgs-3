From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC can no longer any link executables
Date: Wed, 18 Sep 2019 14:02:39 +0000
Message-ID: <69023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69023
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our `ghc` can no longer link executables. For example:

~~~
$ nix-env -iA ghc
$ cat test.hs
import System.IO

main :: IO ()
main = putStrLn "Hello, world."
$ ghc test.hs
Linking test ...
/nix/store/cl1i6bfqnx48ipakj4px7pb1babzs23j-binutils-2.31.1/bin/ld: cannot find -lelf
/nix/store/cl1i6bfqnx48ipakj4px7pb1babzs23j-binutils-2.31.1/bin/ld: cannot find -ldw
collect2: error: ld returned 1 exit status
`cc' failed in phase `Linker'. (Exit code: 1)
~~~

This issue is present in current versions of `master`. Compiling and linking works fine with an older revision, say 1a1a7ed26652545dc6a2e2bd02f7812e1b37d196.

It looks like this might be related to some change in binutils, maybe?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69023
