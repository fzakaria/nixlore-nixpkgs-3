From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbindgen: Disable tests rather than abusing RUSTC_BOOTSTRAP
Date: Thu, 25 Jul 2019 10:37:24 +0000
Message-ID: <65303.c514993245@nixpkgs.nixlore.dev>
In-Reply-To: <65303@nixpkgs.nixlore.dev>
References: <65303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65303#issuecomment-514993245
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @andir When passing a `--` argument to `cargo test`, the rest of the arguments are passed through to the test executable. So yes it’s possible to add runtime flags to the test suite. I’m not planning to work on that though.

I started implementing `checkFlags` for `buildRustPackage` so we can restrict the tests that will be run.

My current WIP can be seen at https://github.com/NixOS/nixpkgs/compare/master...andir:rust-checkflags?expand=1

Going this route is probably better then disabling tests and/or requiring `RUSTC_BOOTSTRAP`.
