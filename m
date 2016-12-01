From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: simplify stdenv calling of top-level: fewer inferred and re-inferring arguments
Date: Thu, 01 Dec 2016 00:31:09 +0000
Message-ID: <15043.c264042191@nixpkgs.nixlore.dev>
In-Reply-To: <15043@nixpkgs.nixlore.dev>
References: <15043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15043#issuecomment-264042191
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp Do you have time to re-review? Basically I went the opposite course of stripping the all the debugging hand-holds. Differences are roughly:
 - No more default arguments for debugging
 - `crossSystem` no longer defaults to `null` per stage and must be explicitly provided (but this is analogous to `system` and `platform`)
 - The first commit now also makes `pkgs/stdenv/default.nix` just the default rather than an attrset of them all (the others were already not exposed by that commit)
 - `top-level/default.nix` can take a custom stdenv now---one could already override it with config but same goes for platform and that's manually specifiable too.

If you want to diff, github.com/Ericson2314/nixpkgs/tree/cross-debug is the old version, and `cross-*` are some other ideas I tossed around. (github's comparing of diverged branches is unfortunately totally broken, so you'd have to use the CLI.0
