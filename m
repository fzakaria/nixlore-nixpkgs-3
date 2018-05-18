From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feature/nix from buildpackages
Date: Fri, 18 May 2018 19:16:14 +0000
Message-ID: <40636.c390306098@nixpkgs.nixlore.dev>
In-Reply-To: <40636@nixpkgs.nixlore.dev>
References: <40636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40636#issuecomment-390306098
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  After all nix is run on the build machine, no?

Ahhh. Yeah never think about where the current package *will* be used, because assumptions on the downstream will cripple composition. Instead, since cabal2nix depends on nix at run time, cabal2nix and cabal2nix's nix must come from the same bootstrapping stage. If we are doing a `callCabal2nix` on the current machine, yes `cabal2nix` and `nix` would come from `buildPackages` and run on the build machine. But if we are cross-compiling an entirely NixOS with `cabal2nix` pre-installed globally, both come from `pkgs` as both will run on the host machine.

In short, `buildPackages.cabal2nix -> buildPackages.nix`, `pkgs.cabal2nix -> pkgs.nix`, `targetPackages.cabal2nix -> pkgs.nix`.
