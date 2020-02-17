From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchcargo: use flat tar.gz file for vendored src instead of recursive hash dir
Date: Mon, 17 Feb 2020 15:53:57 +0000
Message-ID: <78501.c587056733@nixpkgs.nixlore.dev>
In-Reply-To: <78501@nixpkgs.nixlore.dev>
References: <78501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78501#issuecomment-587056733
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See here: https://github.com/NixOS/nixpkgs/pull/80262/files/f180adc0c1cdba75a5fd540d8a86880e36aade0b#r379944118

Because you're using `src = ./.;`, the name of the source package is not "source", so it's failing to find the Cargo.lock to compare against the cargoSha256 vendor dir.  Can you try rebuilding shelfie with that PR and see if it "just works"?

That's on the staging branch, so cheaper/faster alternatives are to fix it with either the LHS or RHS of a diff like this:
https://github.com/NixOS/nixpkgs/pull/80239/files

E.g., you can either use the legacy cargo fetcher, which won't validate that your src and cargoSha256 are in sync, or you can `ln` the source dir to be explicitly named `source`.
