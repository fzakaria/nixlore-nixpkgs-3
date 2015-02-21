From: "valeriangalliat" <valeriangalliat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add io.js
Date: Sat, 21 Feb 2015 13:56:14 +0000
Message-ID: <6234.c75372671@nixpkgs.nixlore.dev>
In-Reply-To: <6234@nixpkgs.nixlore.dev>
References: <6234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6234#issuecomment-75372671
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just rebased on `master` because `nox-review pr` was not able to merge the PR, but I didn't changed the actual Nix expression for io.js. :)

Anyway, `nox-review pr` is failing on my side; it fails during the compilation of the `buffertools` Node module, when compiling `Release/obj.target/buffertools/buffertools.o`, with numerous compilation errors (can reproduce with `nix-build -A iojsPackages.stream-splitter-transform` and `nix-build -A nodePackages.stream-splitter-transform` which depends on some version of `buffertools`, but the direct `nodePackages.buffertools` and `iojsPackages.buffertools` works.

On Travis side, it seems to have killed the process because it was taking too much time (or log size too big, that's the only "error" I see).
