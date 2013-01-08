From: "dysinger" <dysinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC 7.4.x & 7.6.x & possibly older are broken wrt static compilation
Date: Tue, 08 Jan 2013 17:45:04 +0000
Message-ID: <249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249
X-GitHub-Login: dysinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test:

$ echo 'main = print "hello"' > hello.hs
$ ghc -O2 --make -static -optc-static -optl-static -optl-pthread hello.hs

/nix/store/3mni8w684pn8rkfywf1xwa3nmb62wwz4-binutils-2.21.1a/bin/ld: cannot find -lgmp
collect2: ld returned 1 exit status

Something is not right with libgmp. On my hand-compiled 7.6.1 for ubuntu it works fine using libgmp3 in it's normal place.  I am suspicious as there is a note in the nix expr for 7.6.1 that says the build failed because of gmp.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/249
