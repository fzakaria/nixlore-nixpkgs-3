From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustUnstable builds rustc twice
Date: Thu, 24 Nov 2016 16:18:02 +0000
Message-ID: <20692.c262810704@nixpkgs.nixlore.dev>
In-Reply-To: <20692@nixpkgs.nixlore.dev>
References: <20692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20692#issuecomment-262810704
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rustc-unstable` is bootstrapped by `rustc-beta` which is bootstrapped by `rustc-stable`. See https://github.com/rust-lang/rust/blob/master/src/stage0.txt#L5-L8

That said, I don't recommend to use `rustc-unstable` form `nixpkgs`. We currently don't have the manpower to update it every day (and don't really want to as nightlies don't belong in `nixpkgs`). It currently is stuck at `2016-07-25` which is older than our current `stable` compiler.

For playing with unstable I currently use the following file in a `nix-shell` environment. http://p.tarn-vedra.de/nightly.nix.html

It downloads the *current* nightly build. This is inherently impure, but fine for development (or even basic non-public deployments). It's a modified version of a gist someone in the irc channel gave me, but I can't find it anymore (else I'd like to give credit).
