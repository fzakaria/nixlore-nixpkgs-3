From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] First attempt at fixing haskell packages collision issues with native ghc packages.
Date: Thu, 20 Nov 2014 16:19:03 +0000
Message-ID: <5060.c63833868@nixpkgs.nixlore.dev>
In-Reply-To: <5060@nixpkgs.nixlore.dev>
References: <5060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5060#issuecomment-63833868
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch re-implements a mechanism we already have in `pkgs/top-level/haskell-defaults.nix`. The file overrides attributes from `haskell-packages.nix` in GHC-version-specific manner, i.e. all attributes that refer to GHC core packages are replaced by `null` to ensure that people don't install that package into their compiler environment.

The problem with `xhtml` that you've run into is a different one: GHC 7.8.3 ships a _.so file for the xhtml library because the compiler itself requires code from that library. GHC does *not_ ship the interface files and package.conf entries, however. This is a bug in GHC: you end up in a situation where you cannot install xhtml (because the copy from Nx collides with the one from the compiler), but you cannot use the copy from the compiler either (because it's incomplete). See http://lists.science.uu.nl/pipermail/nix-dev/2014-April/012992.html and https://ghc.haskell.org/trac/ghc/ticket/8919 for further details.
