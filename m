From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage: found duplicate version of package
Date: Wed, 04 May 2022 08:49:09 +0000
Message-ID: <30742.c1117069197@nixpkgs.nixlore.dev>
In-Reply-To: <30742@nixpkgs.nixlore.dev>
References: <30742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30742#issuecomment-1117069197
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue, and in my case it was possible to work around / fix it in the upstream Cargo package. In my case, the problem was a patched dependency through `[patch.crates-io]` in `Cargo.toml`, but that dependency was coming from a Git repository with many interdependent crates, and I did not patch all of them. Adding an entry to the `[patch.crates-io]` section for these transitive dependencies until `cargo vendor` stopped complaining fixed the issue for me.
