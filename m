From: "dnaq" <dnaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate: erroneously builds binary as library
Date: Sat, 06 Jul 2019 07:05:21 +0000
Message-ID: <64313.c508903228@nixpkgs.nixlore.dev>
In-Reply-To: <64313@nixpkgs.nixlore.dev>
References: <64313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64313#issuecomment-508903228
X-GitHub-Login: dnaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir I've started working on it, but when running nox-review wip it seems like the crate `c_vec` fails to build. Looking at the source of `c_vec` it seems like the old versions used paths like `src/c_vec.rs`, whereas the new versions (same major release) uses `src/lib.rs` instead. See https://github.com/GuillaumeGomez/c_vec-rs/commit/80ce3504add4283c6bc444f168865c3cd800056a.

The only thing that depends on c_vec in nixpkgs is way-cooler, but I'm not sure on how to regenerate the nix-files for it. We should be able to bump its dependency version somehow.
