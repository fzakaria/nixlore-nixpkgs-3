From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion in Haskell overlays for some packages
Date: Mon, 11 Mar 2024 14:22:15 +0000
Message-ID: <83098.c1988561647@nixpkgs.nixlore.dev>
In-Reply-To: <83098@nixpkgs.nixlore.dev>
References: <83098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83098#issuecomment-1988561647
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at commit https://github.com/NixOS/nixpkgs/commit/2645e1a1eb41742905394db9d7679a1bb3343eeb, it appears to me that the top-level cabal2nix (which `callCabal2nix` uses) was intentionally pinned to `haskell.packages.ghc882` (likely for this reason), and that unpinning it was unintentional.
