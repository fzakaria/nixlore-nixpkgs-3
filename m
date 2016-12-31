From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `intero` is broken: `stack` cannot run `intero`
Date: Sat, 31 Dec 2016 21:55:50 +0000
Message-ID: <21495.c269883229@nixpkgs.nixlore.dev>
In-Reply-To: <21495@nixpkgs.nixlore.dev>
References: <21495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21495#issuecomment-269883229
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you actually can get away with using nix to manage haskell deps, alongside intero. The trick is to set `nix: enable: false` and `system-ghc: true`, and to make sure that your `haskellWithPackages` includes intero. This way, stack will use the 'globally available' ghc/haskell packages, which are actually provided via nix.

there's more about it here, including an example project skeleton http://anderspapitto.com/posts/2016-11-12-skeleton-ghc-ghcjs-project.html
