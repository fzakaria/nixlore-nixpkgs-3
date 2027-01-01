From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: check maintainer and team types
Date: Fri, 01 Jan 2027 00:58:28 +0000
Message-ID: <609980.c8269587952@nixpkgs.nixlore.dev>
In-Reply-To: <609980@nixpkgs.nixlore.dev>
References: <609980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609980#issuecomment-8269587952
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproducing cpu time regressions is difficult, because evaluating all attributes is very painful and slow. But my local stats diff validates the difference seen [in CI](https://github.com/NixOS/nixpkgs/actions/runs/53057879563?pr=609980). There's a 4.2% increase in attrset lookups, a 3.9% increase in primops executed, a 1.8% increase in function calls, and 0.5% increase in total memory usage.

TLDR, this will absolutely regress CI to some degree. We could minimize the impact - like by adding an attribute `__isActuallyARealMaintainer` to all maintainers / teams - but I wonder if we're not missing a simpler solution. Some kind of diff-based linting that would warn on higher-scope attributes taking `with` precedence seems preferable.
