From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dejavu-fonts-full downloads from binary cache but does not build on NixOS
Date: Wed, 14 Aug 2019 18:54:11 +0000
Message-ID: <66598.c521372998@nixpkgs.nixlore.dev>
In-Reply-To: <66598@nixpkgs.nixlore.dev>
References: <66598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66598#issuecomment-521372998
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, indeed #61422 is the solution.

Before commit https://github.com/NixOS/nixpkgs/commit/e9784b1219b94b884d22c69e7f674484c48216c6, `dejavu-fonts-full` was a [fixed-output derivation](https://nixos.org/nix/manual/#fixed-output-drvs).

That meant that even if its dependencies like `fontforge` changed (e.g. because that was overridden to compile against `musl` like I do), it wouldn't build the fonts from source, but fetch them from `cache.nixos.org`. Not having to build the fonts meant that `fontforge` didn't even have to be built at all, so we didn't notice that it doesn't compile against musl, even though it was in the dependencies (`nix-store -qR` of the `.drv`).

In conclusion: `fontforge` probably never built successfully against `musl`, it was just unobservable until https://github.com/NixOS/nixpkgs/commit/e9784b1219b94b884d22c69e7f674484c48216c6. That's why upgrading `static-haskell-nix` to latest nixpkgs `master`, which had that fix, exposed the problem.
