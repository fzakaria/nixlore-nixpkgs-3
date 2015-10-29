From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mates: init at 0.1.0
Date: Thu, 29 Oct 2015 16:51:51 +0000
Message-ID: <10661.c152246516@nixpkgs.nixlore.dev>
In-Reply-To: <10661@nixpkgs.nixlore.dev>
References: <10661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10661#issuecomment-152246516
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed a bug in `fetch-cargo-deps` which was causing your failure.
However, now it's causing a different failure: a hash mismatch.

I believe the reason for the hash mismatch is because there is a git dependency in `Cargo.toml`, which is very hard to make deterministic. It is essentially the same problem as #8567, but it's harder to fix because `cargo` doesn't call into `git`. Instead, it uses git as a library, so we cannot easily fake its output...

For now I'm going to merge your PR, but keep in mind that it's likely that this program will likely continue to experience build failures because of this git dependency in `Cargo.toml`...
