From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang calls readlink on PATH
Date: Thu, 17 Dec 2015 03:12:58 +0000
Message-ID: <6447.c165324939@nixpkgs.nixlore.dev>
In-Reply-To: <6447@nixpkgs.nixlore.dev>
References: <6447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6447#issuecomment-165324939
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is with the GHC-7.10.2 one gets by running `nix-env -i ghc` on OS X 10.11.2

The readlink error output was upon linking a Criterion-based benchmark executable with GHC. In this case, typing `cabal build` after `cabal configure --enable-benchmarks`. I'll note that I couldn't reproduce with a simple "Hello World" executable.

It's likely what @copumpkin said above, but it's a bear to test as it takes nearly 12 hours for me to build everything after changing anything that low in the stack. I didn't do it properly in my first attempt, so I'm building again. I'll report back tomorrow if it works. If it still doesn't work, I'll try to find a reasonable reproducer with the regular nixpkgs release.
