From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to cross compile pkgs.gcc
Date: Thu, 10 May 2018 19:12:24 +0000
Message-ID: <25212.c388155410@nixpkgs.nixlore.dev>
In-Reply-To: <25212@nixpkgs.nixlore.dev>
References: <25212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25212#issuecomment-388155410
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wrong again; `ccWrapperFun` uses `callPackage` so inherits the `buildPackages` in scope in `all-packages.nix`. 

This (https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/linux/default.nix#L96) still seems a bit suspicious  me, though; are packages from a previous stage always executable on the current `buildPlatform`?
