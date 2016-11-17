From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot compile haskellPackages.reflex
Date: Thu, 17 Nov 2016 15:31:46 +0000
Message-ID: <20200.c261278177@nixpkgs.nixlore.dev>
In-Reply-To: <20200@nixpkgs.nixlore.dev>
References: <20200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20200#issuecomment-261278177
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also: https://github.com/reflex-frp/reflex/issues/27#issuecomment-144553713

The [try-reflex/reflex-platform](https://github.com/reflex-frp/reflex-platform) module contains a set of packages which work with reflex. It can be imported into your own build.
1. Run `cabal2nix . > default.nix`.
2. Edit `default.nix` and replace the `haskellPackages =` line with:
   
   ```
    haskellPackages = (import (pkgs.fetchgit {
      url = git://github.com/reflex-frp/reflex-platform;
      rev = "6f7aedfd57678b6e5c46dff3657dc60d40efe427";
      sha256 = "0ch1srgr8l0brk576653zpcn9v31my75xyaz30fkyqx6agf5ahav";
    }) {}).ghcjs;
   ```
3. Run `nix-build` or `nix-shell`.
