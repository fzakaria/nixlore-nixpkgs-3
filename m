From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Wed, 13 May 2020 20:33:15 +0000
Message-ID: <82342.c628230560@nixpkgs.nixlore.dev>
In-Reply-To: <82342@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#issuecomment-628230560
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just pushed the fixes for the three remaining packages.

While the changes seem usable now, the following things need to be done before merging this:

* I think that we need some more feedback from the Rust-users in the community. I can write a Discourse Post for this (unless someone else is faster :p).
* We need at least something in the release-notes and probably some more docs.
* This is now a breaking change since the normalization of the paths in `target/` is done in `installPhase` and I'm surprised how many tests rely on the structure in `target/`. I need to think about this (and the suggestions of @cole-h about this) and probably make this less breaking.
