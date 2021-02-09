From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: General infrastructure for packaging Python packages that use PyO3 / maturin to build native Rust extensions
Date: Tue, 09 Feb 2021 06:01:54 +0000
Message-ID: <83614.c775691612@nixpkgs.nixlore.dev>
In-Reply-To: <83614@nixpkgs.nixlore.dev>
References: <83614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83614#issuecomment-775691612
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `setuptools-rust` is problematic. Not only does it want to use cargo to build rust, which is fine, it also wants to fetch dependencies. Builds should not fetch dependencies.

`tokenizers` switched from `maturin` to `setuptools-rust`. We currently use the same approach as with maturin-based packages (let `buildRustPackage` do the fetching + set up the rust environment):

https://github.com/NixOS/nixpkgs/blob/50d34017c234ac075298658c77817499aa713d58/pkgs/development/python-modules/tokenizers/default.nix#L52
