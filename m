From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeFontsCache: Fix cross-compilation, use nativeBuildInputs
Date: Sat, 23 May 2020 13:54:10 +0000
Message-ID: <73344.c633058326@nixpkgs.nixlore.dev>
In-Reply-To: <73344@nixpkgs.nixlore.dev>
References: <73344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73344#issuecomment-633058326
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tried cross-compiling an aarch64/armv7l system from x86_64-linux since some time now, but I what I meant to say here is that https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/fonts/fontconfig.nix#L58 refers to `pkgs.pkgsi686Linux`, which doesn't really makes sense when producing arm images.

This could have been fixed by https://github.com/NixOS/nixpkgs/pull/84415. @matthewbauer, can you confirm?
