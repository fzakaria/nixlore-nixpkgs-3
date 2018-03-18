From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Rewrite meta-check.nix type checking logic.
Date: Sun, 18 Mar 2018 11:11:07 +0000
Message-ID: <37252.c373989702@nixpkgs.nixlore.dev>
In-Reply-To: <37252@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252#issuecomment-373989702
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here’s a (non-exhaustive) correspondence table.

module types | types-simple
-|-
`string` | n/a
`str` | `string`
`attrs` | `attrs any`
`list` | `list any`
`attrsOf` | `attrs`
`listOf` | `list`
`either l r` | `union [ l r ]`
`loaOf t` | `union [ (list t) (attrs t) ]`
`nullOr` | n/a
`submodule` | ~ `product`/`productOpt`
`enum` | can be trivially built with `restrict`
`ints.between` | can be trivially built with `restrict`
n/a | `sum`
`addCheck` (no description update) | `restrict`

Some of the module types come from the fact that they also contain merging logic and submodule logic, which complicates the base design and lead to the deprecation of some types.
