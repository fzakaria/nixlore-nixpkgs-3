From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.binary-strict: marked as broken although it builds just fine
Date: Wed, 22 Apr 2020 01:04:43 +0000
Message-ID: <85722.c617487584@nixpkgs.nixlore.dev>
In-Reply-To: <85722@nixpkgs.nixlore.dev>
References: <85722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85722#issuecomment-617487584
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schmittlauch Yup, @iblech is correct here.  Just submit a PR to the `haskell-updates` branch that removes the line for `binary-strict` from `broken-packages` in `pkgs/development/haskell-modules/configuration-hackage2nix.yaml`.

After that PR is merged in, `binary-strict` will be available the next time the Haskell package set it updated.
