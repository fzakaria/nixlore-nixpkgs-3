From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to cross compile pkgs.gcc
Date: Thu, 10 May 2018 06:39:31 +0000
Message-ID: <25212.c387966471@nixpkgs.nixlore.dev>
In-Reply-To: <25212@nixpkgs.nixlore.dev>
References: <25212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25212#issuecomment-387966471
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah sorry, that might've been a red herring, I hit the same issue at a later stage when cross compiling.

I don't see how the tools in cc-wrapper always come from `buildPackages` (and this seems to be confirmed by `cannot execute binary file: Exec format error`). It looks like cc-wrapper gets called all over the place without `buildPackages` specified (it defaults to `{}`) in `all-packages.nix`. In `pkgs/stdenv/*/default.nix`, it looks like `coreutils` comes from the previous bootstrapping phase "prevStage", is that supposed to always contain executables that run on the current `buildPlatform`?
