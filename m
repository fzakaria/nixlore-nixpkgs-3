From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading replaced ghc-with-packages with ghc
Date: Mon, 27 Mar 2017 10:16:30 +0000
Message-ID: <23237.c289412363@nixpkgs.nixlore.dev>
In-Reply-To: <23237@nixpkgs.nixlore.dev>
References: <23237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23237#issuecomment-289412363
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, you are right. This might happen when the user's GHC derivation is defined in terms of `haskellpackages.ghc801.ghcWithPackages` instead of `haskellPackages.ghcWithPackages`, because Nix will (correctly) consider `ghc-8.0.2` an update to `ghc-8.0.1-with-packages`. If the user's GHC is defined in terms of the latest compiler, too, then Nix will update to `ghc-8.0.2-with-packages` instead. So this is all expected behavior, IMHO, no bug in Nix or Nixpkgs.
