From: "curiousleo" <curiousleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustPackages.clippy fails to compile: can't find crate fmt_macros
Date: Fri, 10 Jan 2020 15:35:50 +0000
Message-ID: <77358.c573083940@nixpkgs.nixlore.dev>
In-Reply-To: <77358@nixpkgs.nixlore.dev>
References: <77358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77358#issuecomment-573083940
X-GitHub-Login: curiousleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does upstream build clippy?

Good question :) Looking into this, I filed https://github.com/rust-lang/rust-clippy/issues/5037.

clippy is referenced from the rust repository as a submodule.
- https://github.com/rust-lang/rust/blob/1.40.0/.gitmodules#L19-L21
- https://github.com/rust-lang/rust/tree/1.40.0/src/tools

The commit at which clippy is pinned in rust 1.40 is https://github.com/rust-lang/rust-clippy/commit/c8e3cfbdd997839c771ca32c7ac860fe95149a04. Interestingly, that commit actually [failed CI](https://travis-ci.com/rust-lang/rust-clippy/jobs/250265253), though I can't tell why.
