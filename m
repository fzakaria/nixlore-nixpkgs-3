From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hakyll: remove unnecessary patch, unbreak
Date: Thu, 16 May 2019 16:40:48 +0000
Message-ID: <61593.c493143222@nixpkgs.nixlore.dev>
In-Reply-To: <61593@nixpkgs.nixlore.dev>
References: <61593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61593#issuecomment-493143222
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you should instead remove `hakyll` (and dependents of it, if they build) from the list of broken packages here: https://github.com/NixOS/nixpkgs/blob/eca09e0d997546e005241d7c8cd6f8c999bf8496/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L5088

on the haskell-updates branch. Then the next automated update (probably by @peti) of `hackage-packages.nix` will not mark is at broken anymore. Remove the patch on that branch too.
