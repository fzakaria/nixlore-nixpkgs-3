From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Module system improvements
Date: Fri, 31 Dec 2021 15:10:50 +0000
Message-ID: <6794.c1003397767@nixpkgs.nixlore.dev>
In-Reply-To: <6794@nixpkgs.nixlore.dev>
References: <6794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6794#issuecomment-1003397767
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes `(listOf (attrsOf str)).check [ "foo" ]` evaluate to `true`, was that intended? This is a problem because then `check-meta.nix` fails to fail when `meta.maintainers` is not in the right format (see https://github.com/NixOS/nixos-search/issues/391 for discussion).

Would it be too much of a performance impact to reintroduce the correct checks for `listOf` and `attrsOf`? In this case we might simply make `check-meta.nix` aware of this by performing deeper checks.

cc @sternenseemann
