From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang can't find C++ header files
Date: Wed, 24 Jan 2018 22:48:00 +0000
Message-ID: <30670.c360300282@nixpkgs.nixlore.dev>
In-Reply-To: <30670@nixpkgs.nixlore.dev>
References: <30670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30670#issuecomment-360300282
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1) Installing development packages is generally not functional with nixpkgs-- instead, enter a nix-shell with your requirements as inputs (or the convenient `nix-shell -p clang_5` syntax).  This should work on recent nixpkgs, I added tests of this usage a while back so hopefully this stays working.
(This includes using things like using a clang stdenv as others have discussed)

2) AFAICT the issues about borked NIX_CXXSTDLIB_COMPILE are now resolved.  Please report if that's not the case so I can take a look! :)

3) Improving the situation for installed clang would be nice, for a number of reasons including easier use of libclang.  Suggestions welcome, if I get some time I'll see what I can come up with here.
Maybe have it act differently when installed than its normal desired behavior of entirely relying on wrappers?

EDIT:
4) FWIW recently-ish libclang is in `clang_5.cc.lib` instead of `clang_5.cc`.
