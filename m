From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use GHC 7.10.1-RC2 with xmonad (or any environment)
Date: Wed, 28 Jan 2015 11:20:07 +0000
Message-ID: <6015.c71818181@nixpkgs.nixlore.dev>
In-Reply-To: <6015@nixpkgs.nixlore.dev>
References: <6015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6015#issuecomment-71818181
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These errors are caused by GHC's wonderful "non-determinism" feature. My guess is that you mixed up locally built binaries with ones downloaded from Hydra. @Fuuzetsu might be interested in asking you some questions because he's working on fixing that issue in GHC. Anyway, the only way to remedy this is issue is to run `nix-store --delete <GHC>` where `GHC` is the store path of your local 7.10.1-rc2 compiler. This will delete GHC and _all_ package it has built from your system. Now re-build your your environment and hope for the best. :-)

Anyway, this issue is not related to Nix; it's a "feature" of GHC and this issue occurs randomly with all versions of GHC, unfortunately.
