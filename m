From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No error in callHackageDirect when sha256 and ver mismatch
Date: Sat, 18 Apr 2020 02:01:44 +0000
Message-ID: <85237.c615538217@nixpkgs.nixlore.dev>
In-Reply-To: <85237@nixpkgs.nixlore.dev>
References: <85237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85237#issuecomment-615538217
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is unfortunately a known Nix problem, not something specific with `callHackageDirect`.

When using Nix, if you don't change the hash of a fixed-output derivation, Nix doesn't realize if all you change are other fields of the derivation (like the `url`).  Or in the case of `callHackageDirect`, the package name or version number.

This is true for all fixed-output derivations (most of the fetchers, etc).  If you google for something like "nix fixed-output derivation no error if change fields other than hash" you should hopefully find a bunch of issues on the Nix issue tracker and on the NixOS discourse of people complaining about this.

I'm closing this since it is not a Haskell-specific issue.
