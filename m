From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: Add darwin support
Date: Wed, 15 Aug 2018 23:40:41 +0000
Message-ID: <45013.c413373839@nixpkgs.nixlore.dev>
In-Reply-To: <45013@nixpkgs.nixlore.dev>
References: <45013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45013#issuecomment-413373839
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can I use that to handle the --with-blas-libs in a uniform way? Right now I have to explicitly pass it in all-packages.nix.

Good question, I don't think you can. You could just make the value dependent on `isDarwin`.

> Maybe sage just doesn't run tests, and that's why they can get away with using openblas on darwin and we can't?

Again, its a bit confusing :grinning: 
They do run the tests on some dependencies sometimes. Specifically, they run the dependencies on all the packages where a `spkg-check` (instructions on how to run the tests are to be run), but not by default. Since there is no `spkg-check` in `build/pkgs/fflas_ffpack`, it looks like they don't run the tests for this package.
