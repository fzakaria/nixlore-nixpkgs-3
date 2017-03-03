From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage is broken
Date: Fri, 03 Mar 2017 12:27:28 +0000
Message-ID: <23282.c283941066@nixpkgs.nixlore.dev>
In-Reply-To: <23282@nixpkgs.nixlore.dev>
References: <23282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23282#issuecomment-283941066
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could actually create a `cargo-nixify` wrapper to generate nix expressions like [bundix](https://github.com/aflatter/bundix) or [go2nix](https://github.com/kamilchm/go2nix) do. Rust now has a source replacement so it could be implemented similar like [cargo-vendor](https://github.com/alexcrichton/cargo-vendor), but generating derivations instead of a `vendor` directory.

Advantages:
 - remove the need of global `rustRegistry` in nix (crate version would be fixed at generation time)
 - fix problems with git repos without a fixed commit revision
 - dependencies do not need to be fetched twice to get the `depsSha256`.
