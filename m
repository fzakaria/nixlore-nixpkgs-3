From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 24 Nov 2017 20:05:15 +0000
Message-ID: <31150.c346890428@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-346890428
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ben0x539: Carnix doesn't yet work with anything other than `path=` and crates.io dependencies. Also, a fixpoint needs to be computed when resolving the features, and Carnix loops when there are unsupported dependencies (this is really bad, I'll fix it soon).

Also, the official way of supplying external dependencies is by adding things to `pkgs/build-support/rust/defaultCrateOverrides.nix` in nixpkgs (introduced in this pull request).
