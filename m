From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: 0.8.7 -> 0.9.0
Date: Mon, 09 Sep 2019 01:41:47 +0000
Message-ID: <65856.c529270802@nixpkgs.nixlore.dev>
In-Reply-To: <65856@nixpkgs.nixlore.dev>
References: <65856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65856#issuecomment-529270802
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer Maybe you didn't but it seems that someone did. See https://github.com/NixOS/nixpkgs/blob/release-19.03/pkgs/development/tools/rust/cbindgen/default.nix and commit f8bcf6771d3de8aa18731df162f4782bcbb352e6.

@andir Yes, I'm on x86_64-linux. Probably you can't reproduce it because your machine already has the derivation cached. This is also the reason why NixOS's Hydra instance usually doesn't notice hash changes. Try changing the `cargoSha256` hash (e.g. change the last character of the `cargoSha256` hash to zero) and then try building it again. Then see if the hash remains the same or if it changed. 

Cargo vendor doesn't seem to have changed recently so maybe some version of a dependency was yanked from `crates.io` for security reasons (and a new minor version published)? Either that or `crates.io` was hacked and some version of a crate was replaced, which seems unlikely. Those are the only two things that occur to me that may have caused this, because dependencies taken from `crates.io` don't usually change.

If anyone could post a build log of the dependencies being fetched perhaps we could compare dependency versions to see if one of them has changed (due to yanking).
