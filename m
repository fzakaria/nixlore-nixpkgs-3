From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: make patchable
Date: Fri, 18 Dec 2026 14:30:10 +0000
Message-ID: <604220.c7843392454@nixpkgs.nixlore.dev>
In-Reply-To: <604220@nixpkgs.nixlore.dev>
References: <604220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604220#issuecomment-7843392454
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218143010.TGOEqd7IGJ6P5DaY1gzbOJbLwp1QcBzyWrXKlgJ0s2Y@z>

I would favor moving to finalAttrs myself, and yes expose npmDepsHash and frontend in the main derivation. The frontend is a hard dependency here, so having it as an embedded attribute isn't costing us much and enabled easy overrideAttrs.

Something like https://github.com/NixOS/nixpkgs/compare/master...adamcstephens:nixpkgs:push-pxrxsqmzrsln?expand=1

This does patch unrelated code in the frontend derivation, but that shouldn't really matter imo.

```
nix-repl> (forgejo.overrideAttrs (old: {patches = old.patches ++ ["ok"]; })).frontend.patches
[
  /Users/adam/git/nixpkgs/pkgs/by-name/fo/forgejo/static-root-path.patch
  «derivation /nix/store/2ayv8rqqkcpnwby5zz43wya72gw1n8g8-go_1_27.patch.drv»
  "ok"
]
```
