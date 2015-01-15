From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python switch from gcc to cc cause distutils to fail compilation of C code
Date: Thu, 15 Jan 2015 13:34:38 +0000
Message-ID: <5655.c70085813@nixpkgs.nixlore.dev>
In-Reply-To: <5655@nixpkgs.nixlore.dev>
References: <5655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5655#issuecomment-70085813
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change was done to prepare the way for the nix-darwin work, which uses clang as the platform compiler. The options were:
- Calling the compiler gcc even when it's not
- Having an entirely separate package set for darwin
- Generalizing gcc to cc

We chose the third. Note that https://github.com/NixOS/nixpkgs/pull/5676 includes a patch that allows you to check `stdenv.cc.cc.isGNU or false` if you actually _need_ a GNU compiler (rather than just needing a compiler that matches the cc command line interface)
