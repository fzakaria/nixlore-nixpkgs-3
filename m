From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotifyd: update cargoSha256 hash
Date: Wed, 07 Aug 2019 06:30:19 +0000
Message-ID: <66233.c518959738@nixpkgs.nixlore.dev>
In-Reply-To: <66233@nixpkgs.nixlore.dev>
References: <66233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66233#issuecomment-518959738
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now investigated a bit. The `cargo-vendor` version bump #57017 requires a change of `cargoSha256hash`, as discussed in #60668. Current hash is the hash required (on x86_64 at least) prior to that version bump. The hash in this PR is the one required after the version bump.

The reason that the current hash worked for me is that I have backported `spotifyd` to my local 19.03 clone, which does not have the `cargo-vendor` version bump.

All in all, the hash should be updated and thus this should be merged.
