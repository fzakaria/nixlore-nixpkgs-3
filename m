From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: nix.binaryCachePublicKeys isn't validated
Date: Thu, 18 Jan 2024 02:49:56 +0000
Message-ID: <38909.c1897685687@nixpkgs.nixlore.dev>
In-Reply-To: <38909@nixpkgs.nixlore.dev>
References: <38909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38909#issuecomment-1897685687
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bit of a necropost, but as per https://github.com/NixOS/nixpkgs/issues/20542, you can use `--option substitute false` to override this on a per-command basis. I do agree that cache keys should probably be verified on build though.

**Edit:** you can avoid rebuilding every single binary by overriding the public key with a good one:
`--option trusted-public-keys 'cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY='`
