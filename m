From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Fri, 28 Jul 2017 20:49:58 +0000
Message-ID: <27657.c318758607@nixpkgs.nixlore.dev>
In-Reply-To: <27657@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#issuecomment-318758607
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just built `nixUnstable` with the new ld-wrapper on macOS. It runs `ld` with exactly the same args as before. (Unless `NIX_STORE` is unset which happens when running `ld` without `nix-build`: it no longer adds dirs for e.g. `-o dist/build/libHSbenaco-0.1.0.0-ghc8.2.1.so` or `-h libHSbenaco-0.1.0.0-ghc8.2.1.so` to rpath because they do not start with `/`.)
