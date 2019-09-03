From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packaging request: texlab
Date: Tue, 03 Sep 2019 13:16:32 +0000
Message-ID: <67934.c527453720@nixpkgs.nixlore.dev>
In-Reply-To: <67934@nixpkgs.nixlore.dev>
References: <67934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67934#issuecomment-527453720
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building the project manually, it also looks like `texlab` depends on nightly rust and won't build with the `RUSTC_BOOTSTRAP = 1` workaround. The variable shouldn't be used unless bootstrapping `rustc` anyway.

I managed to generate a `rustPlatform` using same toolchain defined in the `rust-toolchain` file (using the `nixpkgs-mozilla` overlay), but I don't know if that's the best solution. There should be a better way to build with a nightly compiler...
