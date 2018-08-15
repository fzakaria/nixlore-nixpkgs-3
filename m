From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: Add darwin support
Date: Wed, 15 Aug 2018 23:28:20 +0000
Message-ID: <45013.c413371543@nixpkgs.nixlore.dev>
In-Reply-To: <45013@nixpkgs.nixlore.dev>
References: <45013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45013#issuecomment-413371543
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, they actually provide `.pc` files for `pkg-config` to make `openblas` count as a `cblas` library. Its confusing. So `pkg-config --libs cblas` should actually return the path to openblas (just as `blas`, `lapack` or `openblas` would).

For details see `build/pkgs/openblas/write_pc_file.py` in the sage repo. In nix there is `openblas-pc.nix` for the same purpose (although I'm not actually sure right now if that is still necessary, I'll have to re-check that some time).
