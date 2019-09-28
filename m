From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packaging request: texlab
Date: Sat, 28 Sep 2019 19:00:20 +0000
Message-ID: <67934.c536217032@nixpkgs.nixlore.dev>
In-Reply-To: <67934@nixpkgs.nixlore.dev>
References: <67934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67934#issuecomment-536217032
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar As @efoerster mentioned in https://github.com/latex-lsp/texlab/issues/97, texlab expects a nightly compiler to build. I tried building with `RUSTC_BOOTSTRAP = 1` which is what the `rls` and `racer` packages use to force nightly features on a stable compiler, but it still wouldn't build.

It's possible to use the nightly overlay from https://github.com/mozilla/nixpkgs-mozilla/, but it may be better to wait until Rust 1.39 is released.
