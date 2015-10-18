From: "comonoid" <comonoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Idris won't find libgmp when linking compiled binaries
Date: Sun, 18 Oct 2015 06:48:40 +0000
Message-ID: <10450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10450
X-GitHub-Login: comonoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's try to compile something simple as in example —
https://eb.host.cs.st-andrews.ac.uk/Idris/first.html
(containing main : IO (); main = putStrLn "Hello world";)

\# idris hello.idr -o hello
gcc: rawSystem: runInteractiveProcess: exec: does not exist (No such file or directory)

Okay, let's install gcc —
\# idris hello.idr -o hello
/nix/store/kxf1p7l7lgm6j5mjzkiwcwzc98s9f1az-binutils-2.23.1/bin/ld: cannot find -lgmp
collect2: error: ld returned 1 exit status
FAILURE: "gcc" ["-O2","-fwrapv","-fno-strict-overflow","-DHAS_PTHREAD","-DIDRIS_ENABLE_STATS","-I.","-x","c","/tmp/idris7198853861649760492","-L/nix/store/3x07l4v8wv8msri8r7w5lhb8hg4vw734-idris-0.9.19.1/share/x86_64-linux-ghc-7.10.2/idris-0.9.19.1/rts","-lidris_rts","-lgmp","-lpthread","-I/nix/store/3x07l4v8wv8msri8r7w5lhb8hg4vw734-idris-0.9.19.1/share/x86_64-linux-ghc-7.10.2/idris-0.9.19.1/rts","-lm","-I.","-I.","-I/nix/store/3x07l4v8wv8msri8r7w5lhb8hg4vw734-idris-0.9.19.1/share/x86_64-linux-ghc-7.10.2/idris-0.9.19.1/prelude","-I/nix/store/3x07l4v8wv8msri8r7w5lhb8hg4vw734-idris-0.9.19.1/share/x86_64-linux-ghc-7.10.2/idris-0.9.19.1/base","-o","hello"]

Now installed gmp, but it doesn't matter —
\# idris hello.idr -o hello
/nix/store/kxf1p7l7lgm6j5mjzkiwcwzc98s9f1az-binutils-2.23.1/bin/ld: cannot find -lgmp
[...the same as in previous command...]

What can i do to compile (at least) hello.idr?

Idris REPL is almost ok except some things related to the "outer world", such as putStrLn.
emacs interface is ok.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10450
