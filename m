From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Add support for Rust / Cargo packaging
Date: Thu, 23 Apr 2015 01:11:52 +0000
Message-ID: <7501.c95380078@nixpkgs.nixlore.dev>
In-Reply-To: <7501@nixpkgs.nixlore.dev>
References: <7501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7501#issuecomment-95380078
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I've just noticed that there was a bug and I've just added a fix for it. It turns out that `Cargo.lock` was actually being ignored, causing `depsSha256` to have to be changed whenever `rustRegistry` was updated. See the bug fix's commit comment for more details.

I've also found a way to get rid of the `/proc/self/cwd` (and associated symlink) hack, however it has a drawback: it depends on a few more internal details of how `cargo` works (specifically, it will require exact knowledge of how `cargo` hashes the registry index URL, and also a couple more details about the directory structure that `cargo fetch` creates).

However, the major benefit is that it would make `buildRustPackage` work on platforms other than Linux, due to getting rid of this platform-specific hack. It should also make the build a bit faster, because the registry index directory structure wouldn't have to be recreated by `cargo` when we do `cargo build --release`.

I assume this is a worthwhile tradeoff, so if nobody objects I will start working on it tomorrow.
