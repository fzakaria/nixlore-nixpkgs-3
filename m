From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Application Migration to fetchCargoTarball Implementation
Date: Tue, 25 Feb 2020 04:56:30 +0000
Message-ID: <79975.c590683466@nixpkgs.nixlore.dev>
In-Reply-To: <79975@nixpkgs.nixlore.dev>
References: <79975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79975#issuecomment-590683466
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing `legacyCargoFetcher` and updating the `cargoSha256` for `pkgs/development/tools/parinfer-rust/default.nix` behaved weirdly.  On NixOS, it built successfully, but the same commit on MacOS  complained that the same hash is incorrect and tells me to enter all 1s to recompute it.  

When I do so, it suggests the hash I tried in the first place.  When I added the hash back, it built.  After it successfully built, I seem to be able to use it from the nix store without issues?

Is it possible there's something nondeterministic here?

See #81005
