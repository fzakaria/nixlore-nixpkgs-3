From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inconistent Haskell Binaries
Date: Mon, 11 May 2015 12:09:21 +0000
Message-ID: <7792.c100887882@nixpkgs.nixlore.dev>
In-Reply-To: <7792@nixpkgs.nixlore.dev>
References: <7792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7792#issuecomment-100887882
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> $ nix-store -q --referrers /nix/store/pwgwx7p0r262rz8v26rp1mjw1z6cj8vb-ghc-7.10.1

gives you the list of packages that depend on GHC. Basically, you have to remove all Haskell packages from all profiles in `/nix/var/nix/profiles`. Then `nix-store --delete ...` the GHC derivation to remove all of it. Then re-install with `--option binary-caches http://hydra.cryp.to` _xor_ `--option binary-caches http://hydra.nixos.org` _xor_ `--option build-use-substitutes false`. Personally, I take my Linux/x86_64 binaries from `hydra.cryp.to`, and I'm pretty sure they're consistent. They may be inconsistent with `hydra.nixos.org`, though, which is out of my control.
