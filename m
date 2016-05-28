From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo: 0.9.0 -> 0.10.0 (homu-tmp)
Date: Sat, 28 May 2016 12:39:08 +0000
Message-ID: <15774.c222306497@nixpkgs.nixlore.dev>
In-Reply-To: <15774@nixpkgs.nixlore.dev>
References: <15774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15774#issuecomment-222306497
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@retrry Last night I updated `rustc` to version 1.9.0. Rust 1.9.0 introduced some breaking changes and cargo `0.10.0` can't build against it. This commit is actually updating to `homu-tmp` which was released 3 days ago. This version builds fine against rust 1.9.0. However `cargo --version` still gives `cargo 0.10.0 (built 2016-05-28)` which is why I decided to just leave it as `0.9.0 -> 0.10.0` for consistency. It does break some crates e.g. those that depend on older versions of the `curl` crate but I intended to update those as well.

@the-kenny that's awesome! I will wait for you then. I noticed that this package ignores `sha256` hashes.  For example, even though I didn't update the hashes for `cargo`, this package was still able to build just fine. Have you already looked into that as well?
