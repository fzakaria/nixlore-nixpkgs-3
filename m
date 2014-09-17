From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargoSnapshot: Add package
Date: Wed, 17 Sep 2014 23:13:38 +0000
Message-ID: <4074.c55975134@nixpkgs.nixlore.dev>
In-Reply-To: <4074@nixpkgs.nixlore.dev>
References: <4074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4074#issuecomment-55975134
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a good question, and I'm not sure. I would tend to create a fetchcargo fixed-output derivation, as it seems less error-prone.

However, if we want to keep only one copy of each library in NixOS (as it's typically done for other languages), that probably wouldn't work.

The problem, as I understand it, is that the Cargo.lock file references a specific git commit for each library that a program uses. The program is not guaranteed to work well if we don't build it with that commit.

But since each Rust program may specify a different commit for the same library, e.g., 10 different games may reference 10 different commits for the same rust-sdl library, so we would end up with 10 different copies of rust-sdl.

So I think it depends on how much work we want maintainers to dedicate to Rust programs.
Using a simple fetchcargo command would be simple, reliable, and less work, but not optimal in terms of disk space and probably in terms of security.

Alternatively, a cargo2nix would be more efficient in terms of disk space and probably better in terms of security, but it could be harder to maintain packages that way (as updating a library because of one program may break other programs).

We could try to figure out what other distros are doing... maybe maintaining Rust libraries wouldn't be much harder than in other languages. Also, it remains to be seen whether Rust libraries will actually make releases (with version numbers and everything) or whether Rust programs are simply supposed to reference specific git commits and that's it.
