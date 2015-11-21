From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Use per-derivation sandbox profiles
Date: Sat, 21 Nov 2015 19:23:47 +0000
Message-ID: <11001.c158675811@nixpkgs.nixlore.dev>
In-Reply-To: <11001@nixpkgs.nixlore.dev>
References: <11001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11001#issuecomment-158675811
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said, that's why I set `allowSubstitutes = false`. Regardless of the solution, the inputs to what seems to be an identical build will vary across systems. With a framework-specific generated profile, the user can at least read the profile and easily see what exact impure dependencies it's providing. In my opinion that's more user-friendly than needing to run nix-build with high verbosity to read what `pre-build-hook` returned, or possibly having the user `pre-build-hook` override nix's builtin one and suddenly break builds that require frameworks.
