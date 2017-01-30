From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix-prefetch-source
Date: Mon, 30 Jan 2017 10:44:03 +0000
Message-ID: <21734.c276030790@nixpkgs.nixlore.dev>
In-Reply-To: <21734@nixpkgs.nixlore.dev>
References: <21734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21734#issuecomment-276030790
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, but I've reverted this for two reasons:
* It relies on `importJSON`, which I think is unnecessary. JSON doesn't add anything over Nix expressions and requires users to constantly switch between two syntaxes when editing a Nix package.
* It enshrines a style of having external src.json (or src.nix) files, rather than having the version info *in* the main package expression. IMHO having one file is more readable (and doesn't pollute the repo with lots of tiny files). I realize that this is subjective, but it *is* the standard structure for Nix packages which shouldn't be changed without good reason. (And "a separate src.json is easier to generate" is not a great reason, because it prioritizes the convenience of tool builders over the convenience of human readers.)
