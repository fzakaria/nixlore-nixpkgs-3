From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.cabal-helper build failed on current master
Date: Sat, 06 Jan 2018 15:41:04 +0000
Message-ID: <32969.c355754871@nixpkgs.nixlore.dev>
In-Reply-To: <32969@nixpkgs.nixlore.dev>
References: <32969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32969#issuecomment-355754871
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that's to be expected. GHC 8.2.2 selects a newer version of the `Cabal` library, without checking whether `cabal-helper` builds with it correctly. I guess this would be resolved if `cabal-helper` updated to version `0.8` on hackage. Otherwise, we'd have to hack the derivation quite a lot to depend on an older `Cabal` library version.
