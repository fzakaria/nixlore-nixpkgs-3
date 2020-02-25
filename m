From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Application Migration to fetchCargoTarball Implementation
Date: Tue, 25 Feb 2020 23:52:12 +0000
Message-ID: <79975.c591145896@nixpkgs.nixlore.dev>
In-Reply-To: <79975@nixpkgs.nixlore.dev>
References: <79975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79975#issuecomment-591145896
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@B4dM4n / @Ma27 `cargo-make` and `rink` are both fixed by https://github.com/NixOS/nixpkgs/pull/80262, along with anything else that has custom patches or fetcher mutations for the Cargo.lock files.  It's been open for a week and a half, waiting for a merge.  I think it's good to go though as I've addressed all the PR feedback.

No offense taken; this doesn't need to get backported to 20.03, though that would mean that you'd have to set the fetcher to false and re-compute the cargoSha256 when cherry-picking any Rust application back to 20.03 from master.
