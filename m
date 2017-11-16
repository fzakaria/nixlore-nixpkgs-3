From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Thu, 16 Nov 2017 22:39:03 +0000
Message-ID: <31150.c345085937@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-345085937
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another, simpler and more specialized, approach would be for the generated nix file to take a `foreign-deps` argument, and every entry in the generated .nix have `buildInputs = foreign-deps."${crateName}-${version}" or []`. A more general solution to customizing the derivations for specific crates might be preferable, though, since it seems likely to come up now and then.
