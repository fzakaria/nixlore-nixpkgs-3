From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix default.nix is garbage collected
Date: Wed, 11 Jan 2023 21:37:03 +0000
Message-ID: <36190.c1379516477@nixpkgs.nixlore.dev>
In-Reply-To: <36190@nixpkgs.nixlore.dev>
References: <36190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36190#issuecomment-1379516477
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just pointing out that https://github.com/NixOS/nixpkgs/pull/36216 was reverted by https://github.com/NixOS/nixpkgs/pull/194753 to avoid rebuilds, but you can still explicitly add a GC root on `haskellPackages.foo.cabal2nixDeriver`.
