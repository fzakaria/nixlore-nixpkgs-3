From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crazy idea: run ShellCheck on scripts, mkDerivation, runCommand, etc.
Date: Tue, 03 Jan 2017 14:54:23 +0000
Message-ID: <21166.c270131405@nixpkgs.nixlore.dev>
In-Reply-To: <21166@nixpkgs.nixlore.dev>
References: <21166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21166#issuecomment-270131405
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe some of those are fixed-output derivations. I suspect adding a fixed-output derivation containing a statically-linked ShellCheck binary to the Nix stdenv will massively enlarge the minimum closure size for Nix, which is quite undesirable.

A much better idea, I think, is to have a derivation called `shellCheckDerivation` that accepts a derivation as its only argument, and then uses `runCommand` to run ShellCheck on the builder (assuming the relevant values and environment variables are available as attributes, which should be possible). There are some confusing issues here regarding what parts of the script are available statically in the Nix environment, and which need to be computed at derivation-build-time, but I think they are resolvable with some careful thought.
