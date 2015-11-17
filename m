From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p cargo --command "cargo help" does not work
Date: Tue, 17 Nov 2015 18:55:52 +0000
Message-ID: <11053.c157469962@nixpkgs.nixlore.dev>
In-Reply-To: <11053@nixpkgs.nixlore.dev>
References: <11053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11053#issuecomment-157469962
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch!

Wow, I think this calls for a complete refactoring of the rust build system.

Since `cargo` implicitly depends on `rustc`, perhaps it doesn't make sense to have `rust*Platform` anymore, and instead make all Rust builds simply depend on `cargo` (which would itself depend on the stable `rustc`), or `cargoMaster` (which would depend on `rustcMaster`).

Although the name `cargoMaster` could be a bit misleading, because it would not be a version of `cargo` taken from the master branch, it would be a stable version of `cargo` that calls into a version of `rustc` taken from the master branch... so I'm not sure if that would be the best way to name it...

**EDIT:** never mind, I had forgotten about `rustRegistry` and the whole `buildRustPackage` stuff. So some refactoring might still be needed, but I wouldn't rip out `rust*Platform` just yet.
