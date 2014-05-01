From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.threepennyGui: Fix by requiring aeson-0.6.2.1
Date: Thu, 01 May 2014 10:41:27 +0000
Message-ID: <2459.c41899019@nixpkgs.nixlore.dev>
In-Reply-To: <2459@nixpkgs.nixlore.dev>
References: <2459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2459#issuecomment-41899019
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing this means you need to move `aeson/default.nix` to `aeson/aeson_0_7.nix`, and set `aeson = aeson_0_7` in `haskell-packages.nix`. Have a look at another library with multiple versions to see the standard for having multiple versions (e.g., QuickCheck).
