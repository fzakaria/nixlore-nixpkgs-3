From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Addded support for ./doc, ./lib files, added (pre|post)Install support.
Date: Tue, 16 Apr 2013 08:11:33 +0000
Message-ID: <466.c16431715@nixpkgs.nixlore.dev>
In-Reply-To: <466@nixpkgs.nixlore.dev>
References: <466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466#issuecomment-16431715
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have wanted to switch `pkgs/build-support/cabal/default.nix` from
ghc-wrapper to ghcWithPackages for a while now, but haven't done it so
far. We have internal issues with ghc-wrapper as well. Some packages
rely on the `ghc-paths` library to find the paths to certain compiler
components. That mechanism won't work with ghc-wrapper, which results in
broken builds and/or test suite runs. ghcWithPackages interacts more
nicely with ghc-paths, so it would be superior for internal use, too.
IMHO, it's just a matter of time before we get rid of ghc-wrapper
internally, too.

The biggest advantage of ghc-wrapper is that it's very simple to use.
It's possible to install any Haskell library into a profile, and a GHC
binary from that same profile will find it. That's nice, user-friendly
behavior. ghcWithPackages, on the other hand, forces users to write a
Nix expression to use GHC, which is kind of inconvenient.
