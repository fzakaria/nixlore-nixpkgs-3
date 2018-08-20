From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustpackage: failed to load source for a dependency on $x
Date: Mon, 20 Aug 2018 20:01:09 +0000
Message-ID: <44465.c414444053@nixpkgs.nixlore.dev>
In-Reply-To: <44465@nixpkgs.nixlore.dev>
References: <44465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44465#issuecomment-414444053
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien Thanks a lot for identifying the issue. I provided a naive implementation of it in #45402.

It seems like, there are only 69 instances of `cargoSha256` at current Nixpkgs. Personally I find it tempting to just adjust these hashes in one treewide commit. As `Cargo.toml` is not altered, there should be no change in the pulled sources, as crates.io is still responsible for delivering the right sources.
