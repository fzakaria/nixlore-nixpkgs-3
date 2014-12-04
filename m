From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Do not merge] Rust packaging
Date: Thu, 04 Dec 2014 15:13:34 +0000
Message-ID: <4568.c65645827@nixpkgs.nixlore.dev>
In-Reply-To: <4568@nixpkgs.nixlore.dev>
References: <4568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4568#issuecomment-65645827
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I've started working on a new approach, which makes package expressions nicer. The result can me seen there: https://github.com/madjar/nixpkgs/blob/rust/pkgs/development/tools/build-managers/cargo/default.nix.

The good news is that cargo now build without any trouble in NixOS. The bad news is that cargo now wants to fetch its registry: we can't keep it around because it's nondeterministic as hell, but if it isn't there, cargo tries to download at build time (which is not possible).

So, for now, it stuck until it's possible to build without fetching in cargo.
