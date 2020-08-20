From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Thu, 20 Aug 2020 09:04:17 +0000
Message-ID: <85542.c677474473@nixpkgs.nixlore.dev>
In-Reply-To: <85542@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#issuecomment-677474473
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't want to prevent this from being merged soon. But could the bootstrapping Rust versions be separated from the "user-facing" Rust?

Specifically, it would be nice if the bootstrap rusts could use a separate rustc.nix, even a copy-paste duplicate. That way, bugs (that are not relevant to bootstrapping) can be fixed without causing the entire rust version chain to re-compile. If this were to be implemented, it would probably be good to indicate that early Rust versions are not supported beyond use for bootstrapping, perhaps hiding thstese versions from the user :-)

Edit: I think the above would allow us to bootstrap the main rustc from source without worrying about long build times when developing/cross-compiling Rust in Nixpkgs

P.S. Tysm @ProgVal for writing this PR. I'm super excited!
