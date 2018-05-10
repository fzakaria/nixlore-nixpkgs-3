From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to cross compile pkgs.gcc
Date: Thu, 10 May 2018 22:57:28 +0000
Message-ID: <25212.c388210355@nixpkgs.nixlore.dev>
In-Reply-To: <25212@nixpkgs.nixlore.dev>
References: <25212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25212#issuecomment-388210355
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are packages from a previous stage always executable on the current `buildPlatform`?

Yes! These are the axioms that makes the cross infrastructure tick:
 - `buildPackages.hostPlatform = pkgs.buildPlatform`
 - `buildPackages.targetPlatform = pkgs.hostPlatform`
 - `buildPackages.targetPackages = pkgs`
 - `pkgs = targetPackages.buildPackages`
 ...

The annoying cruft is that per https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/booter.nix#L101-L104 is that `{build,target}Packages` doesn't always resolve the adjacent stages, which used by the legacy native stdenv boostrapping. When those are redone, that will go away. The good thing is since those bad stages are all native, the platform (as opposed to package set) rules are still true.
