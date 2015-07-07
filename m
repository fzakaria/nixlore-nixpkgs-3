From: "telotortium" <telotortium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rustc: 1.0.0 -> 1.1.0
Date: Tue, 07 Jul 2015 15:10:00 +0000
Message-ID: <8668.c119233939@nixpkgs.nixlore.dev>
In-Reply-To: <8668@nixpkgs.nixlore.dev>
References: <8668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8668#issuecomment-119233939
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flosse I've updated cargo locally too, as well as `rustPlatform` in order to build cargo. I have a couple more questions:
1. They've started to release cargo with SemVer-based version numbers (specifically, I've built 0.3.0, which builds with stable Rust 1.1.0). Should we switch over the non-snapshot build to use these numbers rather than dates?
2. I've switched `rustCargoPlatform` to use the stable `rustc` rather than the nightly `rustcMaster`. OK?
3. No new Cargo snapshot has been made in the rust-lang/cargo repo, so `cargoSnapshot` has not been updated and is even more out of date than before. Is there a way to hide the `cargoSnapshot` package from `nix-env -qa`, since it's only used to build `cargo`?
