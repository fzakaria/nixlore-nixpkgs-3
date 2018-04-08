From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to override the default compiler
Date: Sun, 08 Apr 2018 12:17:45 +0000
Message-ID: <38552.c379545980@nixpkgs.nixlore.dev>
In-Reply-To: <38552@nixpkgs.nixlore.dev>
References: <38552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38552#issuecomment-379545980
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guesses: boost needs to compile executables to be ran _during_ the build already, so it also uses `buildPackages.stdenv.cc` to cross-compile well, but the build scripts aren't careful enough, so when you do _not_ cross-compile, these two compilers get mixed.  (Usually for non-cross they're the same so it ~doesn't really matter~ isn't noticeable in those cases.)  We were fixing a similar problem for the kernel in 3d24c5ee / #34882.
