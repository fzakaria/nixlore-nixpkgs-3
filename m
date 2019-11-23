From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: add lib output
Date: Sat, 23 Nov 2019 14:22:33 +0000
Message-ID: <73803.c557801855@nixpkgs.nixlore.dev>
In-Reply-To: <73803@nixpkgs.nixlore.dev>
References: <73803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73803#issuecomment-557801855
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we have a way to list all the rust packages in hydra? I don't know about one, but it'd be nice to be able to check that landing this PR doesn't dramatically increase the number of failures.

Yes we do. ofBorg did do that check for us already: https://gist.githubusercontent.com/GrahamcOfBorg/65e023463bccb03ab9f479057707a161/raw/7b6376dd8a0814a98cfff827cb0fd24e20c6b716/Changed%2520Paths


And these are all those that are relevant:
@GrahamcOfBorg build toml2nix carnix cargo-update cargo-download buildRustCrateTests

> Also, this probably needs release notes.

What kind of notes do you like to see for this? We have a bit of (outdated?) `buildRustCrate` documentation that needs to be fixed but that is probably out of scope for this change. We could state that we are now splitting the builds and everything is much better… Not sure if that is of much value but could be documented. From a user perspective there is not really a change.
