From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rustc: 1.0.0 -> 1.1.0
Date: Tue, 07 Jul 2015 15:27:22 +0000
Message-ID: <8668.c119238922@nixpkgs.nixlore.dev>
In-Reply-To: <8668@nixpkgs.nixlore.dev>
References: <8668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8668#issuecomment-119238922
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@telotortium 
1. I think that should be fine, but IMO you should also change fetchgit's rev attribute (i.e., the `src.rev` attribute) in cargo's `default.nix` file to be `"refs/tags/0.3.0"`.
2. Perfect
3. I don't know whether there is a better way to do this (it seems kind of hack), but if you change `cargoSnapshot = callPackage...` to something like `cargoSnapshot = { cargo = callPackage... };`, then `nix-env` won't see it (unless you'd also add a `recurseIntoAttrs`). In this case you'd then have to change `cargoSnapshot` references to `cargoSnapshot.cargo`. But I suspect that there's a better way to do this...
