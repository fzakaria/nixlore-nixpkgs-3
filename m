From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to `unbreak` haskellPackages.ip ?
Date: Sat, 25 May 2019 15:27:55 +0000
Message-ID: <62043.c495926678@nixpkgs.nixlore.dev>
In-Reply-To: <62043@nixpkgs.nixlore.dev>
References: <62043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62043#issuecomment-495926678
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First of all there are 2 versions in `hackage-packages.nix`: `ip` and `ip_1_5_0`. How come two packages are generated ?

The `default-package-overrides` section of `configuration-hackage2nix.yaml` constrains `ip` to version 1.4.x as per Stackage LTS 13.x. Therefore, that is our default version and the newer version is added with a version suffix attached to make it available for people who need the latest. The same applies to `hspec` et al.
