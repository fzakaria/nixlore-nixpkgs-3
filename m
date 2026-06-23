From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: overrideScope loses previously applied overrides
Date: Tue, 23 Jun 2026 18:16:15 +0000
Message-ID: <26852.c4782161455@nixpkgs.nixlore.dev>
In-Reply-To: <26852@nixpkgs.nixlore.dev>
References: <26852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26852#issuecomment-4782161455
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified fixed on current `master`. Stamping a marker via `overrideCabal` and then applying `overrideScope` to `haskellPackages.git-annex` now preserves the override regardless of order (both orders eval to `git-annex-MARKER`). `haskell.lib.compose.overrideCabal` patches the derivation's `overrideScope` to re-apply the cabal override on top of the scope override (`pkgs/development/haskell-modules/lib/compose.nix:49`). Closing as resolved.

Assisted-by: claude-code with claude-opus-4-8[1m]-high
