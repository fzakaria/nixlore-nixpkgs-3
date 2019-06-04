From: "toraritte" <toraritte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkShell needs more documentation in the manual
Date: Tue, 04 Jun 2019 23:20:17 +0000
Message-ID: <58624.c498878615@nixpkgs.nixlore.dev>
In-Reply-To: <58624@nixpkgs.nixlore.dev>
References: <58624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58624#issuecomment-498878615
X-GitHub-Login: toraritte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding @manveru's summary (from [discourse thread](https://discourse.nixos.org/t/mkshell-vs-buildenv/681)):

> all [`mkShell`] does is provide some defaults for a `stdenv.mkDerivation`. So you don’t need to give it a `src` or `name`, all you really need is `buildInputs`, maybe a `shellHook` that runs when you enter the `nix-shell`, and any env variables you want.

I always wondered why certain examples use `mkDerivation` while others prefer `mkShell`, and [the Nixpkgs manuals `mkShell` section](https://nixos.org/nixpkgs/manual/#sec-pkgs-mkShell) is not overly informative.

EDIT:
+ [initial PR for 'mkShell`](https://github.com/NixOS/nixpkgs/pull/30975) (via [Ryan Chan's blog post](https://rycwo.xyz/2019/02/16/nixos-series-dev-env))
+ [PR to make `mkShell` more composable](https://github.com/NixOS/nixpkgs/pull/63701)
