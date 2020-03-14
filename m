From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC-8.6.5 can't build time-compat due to dependency conflict
Date: Sat, 14 Mar 2020 02:47:31 +0000
Message-ID: <82501.c599001110@nixpkgs.nixlore.dev>
In-Reply-To: <82501@nixpkgs.nixlore.dev>
References: <82501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82501#issuecomment-599001110
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maksbotan Now that `master` is based on LTS-15 (GHC-8.8), the GHC-8.6 packages are no longer really being maintained.

Here's a couple things you could do if you're interested in having this work:

1. Just go back to 19.09 (which should be using ghc-8.6).  `time-compat` should hopefully be working there?

1. Get upstream of `time-compat` to release a new version that is compatible with both ghc-8.6.5 and ghc-8.8.

1. Send an override to nixpkgs to [configuration-ghc-8.6.x](https://github.com/NixOS/nixpkgs/blob/991bbef68351b4aa228f5f763c8d2ded2aeeb84e/pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix) fixing up versions or whatever is required to get everything compiling.
