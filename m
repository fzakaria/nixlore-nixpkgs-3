From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add some `lib` helpers
Date: Fri, 01 May 2026 01:58:04 +0000
Message-ID: <28574.c4357372667@nixpkgs.nixlore.dev>
In-Reply-To: <28574@nixpkgs.nixlore.dev>
References: <28574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28574#issuecomment-4357372667
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The keeper helpers from this issue landed:

- `lib.types.oneOf` — `lib/types.nix:1577-1585`
- `lib.types.strMatching` — `lib/types.nix:573-586` (slightly different shape: takes a pattern and returns a string type, rather than composing onto an existing type)

The rest have one-liner equivalents or are partial-function variants that `lib` doesn't usually take:

- `forceDeep` — just `x: builtins.deepSeq x x`
- `strings.intercalate` — `lib.concatStringsSep` covers strings
- `lists.foldr1` / `foldl1` / `foldl1'` — `lib.foldl'` with an initial value covers the safe cases

Closing.
