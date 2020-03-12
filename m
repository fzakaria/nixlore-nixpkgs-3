From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: only link build deps into build script
Date: Thu, 12 Mar 2020 13:36:11 +0000
Message-ID: <82404.r373559600@nixpkgs.nixlore.dev>
In-Reply-To: <82404@nixpkgs.nixlore.dev>
References: <82404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82404#pullrequestreview-373559600
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This looks good and makes sense (if the cargo docs are correct).

Could you add a test the `buildRustCrates` that tests this?

Example setup:

Have a dependency A that is used in both the build script and in the actual build (e.g. a simple binary). Then have a version A1 and A2 that differ in some constant they export. Assert for the constant of A1 in build `build.rs` file (during build time) and assert for the constant of A2 in the `main.rs` (during run-time).

I also have some recollection of an issue where those dependencies were not exactly separated as described in the docs. In any case we should follow the upstream docs and fix downstream users if those fail after this change - if this is in fact correct behavior.

I will try to run this through some tests on a personal collection of crates to see where my recollection of issues comes from. Other then that (and the missing test ;)) this looks really good. Thank you! :+1:
