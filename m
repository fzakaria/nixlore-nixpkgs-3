From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packaging request: texlab
Date: Wed, 04 Sep 2019 11:43:03 +0000
Message-ID: <67934.c527864442@nixpkgs.nixlore.dev>
In-Reply-To: <67934@nixpkgs.nixlore.dev>
References: <67934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67934#issuecomment-527864442
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto No problem :smile:  

It looks like the traceback in `cargo-vendor-normalize` is caused by the failure in `cargo vendor`:

https://github.com/NixOS/nixpkgs/blob/3dd112c97e242d9ae7910178e1e1c62febfb6819/pkgs/build-support/rust/fetchcargo.nix#L46

The toml response comes back empty, so the script doesn't find a `source` key.

Building with `nix-build --keep-failed` I noticed that the `LICENSE` file symlinks to itself, which is probably what is causing the failure. Although, I'm not sure how it gets to that state in the first place.
