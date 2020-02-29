From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Application Migration to fetchCargoTarball Implementation
Date: Sat, 29 Feb 2020 15:06:57 +0000
Message-ID: <79975.c592954522@nixpkgs.nixlore.dev>
In-Reply-To: <79975@nixpkgs.nixlore.dev>
References: <79975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79975#issuecomment-592954522
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's the aforementioned poison pill bug, which is now fixed on the staging branch (https://github.com/NixOS/nixpkgs/pull/80262).  Until staging is merged to master, continuing to use the fetcher without the cargoSha256 validation is fine, but if you rebase onto staging it should work.  

The context here is that you have a fixed-output derivation for the `src`, and a fixed-output derivation for all the cargo vendor dependencies; when bumping to a new version, you could easily build the new src with the old dependencies.  So the new fetcher has validation that the two Cargo.lock files are in-sync and correspond to the same update.  

This worked on ~200/220 of the Rust packages, but the remainder had either patches to the lockfiles, no lockfiles at all, or different src directory layouts than the standards you'd get from pulling off github and crates.io, in which case the poison pill would incorrectly poison the build.  The version on staging is capable of handling all known scenarios, so if you give it a try and it doesn't work please do let me know.  

(In the particular case of `src = ./.;` it's especially egregious to poison a build, since there's only 1 fixed-output derivation and thus nothing to get out of sync in the first place! At any rate, that one is fixed too on staging.)
