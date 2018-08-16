From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: Add darwin support
Date: Thu, 16 Aug 2018 12:42:27 +0000
Message-ID: <45013.c413532163@nixpkgs.nixlore.dev>
In-Reply-To: <45013@nixpkgs.nixlore.dev>
References: <45013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45013#issuecomment-413532163
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you'd like to keep it the way it is now, please add a comment to the package file somewhere explaining that openblas with osx causes issues, linking to the upstream issue and mentioning that `blas` is set conditionally in `all-packages.nix`. If we only have the blas conditional in `all-packages.nix` it is likely to be forgotten, even if the issue is fixed upstream in the future.

After that if you're happy with it and tests pass on both platforms, I'd say its good to go.
