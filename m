From: "ottidmes" <ottidmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow extending lib with an overlay
Date: Mon, 10 Dec 2018 17:46:50 +0000
Message-ID: <51797.c445906493@nixpkgs.nixlore.dev>
In-Reply-To: <51797@nixpkgs.nixlore.dev>
References: <51797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51797#issuecomment-445906493
X-GitHub-Login: ottidmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update in the PR has simplified things further, and now does only effect NixOS configurations, to lay the issues of potential impurities at rest, and since it does not affect `nixpkgs/lib/default.nix` anymore, it no longer has to be an overlay, so I changed it to no longer be one, so that I can still easily leverage it in my Nix scripts and REPL. The updated list:

- Not requiring changes to the call site of `./lib/eval-config.nix`, this solves (1).
- There are no additional arguments added anywhere, ~except for `lib/modules.nix`, which needs a reference to the final lib (i.e. the extended one) in order to pass it along as an argument, but that is a safe argument to add and completely internal,~ so (2) does not apply.
- ~I have copied over the `try` function defined in `pkgs/top-level/impure.nix` and added it to the default lib. I wish I could remove the duplication and use lib.try in `pkgs/top-level/impure.nix`, but that would require having to import (inefficient to reuse just one definition) or pass along lib as an argument (I am not sure what the impact of that is, considering potential problems as described in (2)). By defining and using `try` (the interface I would have liked to see for the `tryEval` builtin), we avoid (3).~ <ins>By still using `builtins.tryEval` we still avoid (3). I still wish for the reuse of `try`, but an extra file just for `try` or something like `inherit (import ../../lib/trivial.nix {}) try;` does not seem worth the effort for a one liner.</ins>
- ~By using an overlay, we solve the issue of having to reference to the default lib via `<nixpkgs/lib>` when defining our custom lib, solving (9). And the overlay will be applied in `nixpkgs/lib/default.nix` itself, so everything will automatically refer to the extended lib, with the exception of the default lib itself, which will still be defined in terms of itself (i.e. the way overlays work), which solves (4) and (5).~
- <ins>The problem of (9) is now solved in the same way as the original proposal solved it, by using `nixos-lib`. The problems of (4) and (5) will no longer be addressed, because they might impact the purity of Nix packages, i.e. `NIX_PATH` should not impact code intended to be pure.</ins> (Not sure how I missed that one, so thank you @roberth for bringing it to my attention.)
- ~To make clear that lib will be extended via an overlay rather than replacing it for a custom lib as a whole (as proposed in the existing proposal), I thought it best to name the `NIX_PATH` prefix `lib-overlay`. No, `nixos` prefix (solves (6)), because that would imply too much coupling with NixOS, which is not the case, nor a `nixpkgs` prefix, because like mentioned in (8) `nixpkgs` in `NIX_PATH` and the NixOS `nixpkgs` options refer to Nix packages rather than `nixpkgs` the repo. If you talk about lib in the context of NixOS or some Nix script, it always refers to `<nixpkgs/lib>`, so I propose no prefix.~ <ins>Now the scope of changing lib has changed to just changing it for the module argument passed to NixOS configurations, it now does need a prefix, and then `nixos-lib` is probably best.
- For my configurations I actually do want the heavy machinery of having multiple overlays for my lib, hence my initial idea, but I can realize that by implementing my lib ~overlay~ such that it in turn is defined by multiple overlays, solving (7).
