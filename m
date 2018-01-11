From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on ARM platforms
Date: Thu, 11 Jan 2018 23:04:34 +0000
Message-ID: <33353.c357090582@nixpkgs.nixlore.dev>
In-Reply-To: <33353@nixpkgs.nixlore.dev>
References: <33353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33353#issuecomment-357090582
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp As of the time I write this, if you point your XU4 to the `nixos-unstable-small` channel and override/overlay `haskellPackages` on `armv7l-linux` to `haskell.packages.ghc802`, you should be able to build most of the widely-used Haskell packages for that platform. (The other `unstable` channels will soon follow.)

I've only run into a few problems so far, and most of those were solved with a `dontCheck` or `dontHaddock` override. For the packages that built successfully, I haven't had any run-time problems at all, and I have been running Haskell services on my `armv7l-linux` NixOS hosts for several months, using an overlay I wrote that is no longer needed now that `ghc802` support is in mainline Nixpkgs.
