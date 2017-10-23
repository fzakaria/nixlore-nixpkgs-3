From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `NIX_PATH`-free `nixpkgs`
Date: Mon, 23 Oct 2017 18:05:20 +0000
Message-ID: <30399.c338746320@nixpkgs.nixlore.dev>
In-Reply-To: <30399@nixpkgs.nixlore.dev>
References: <30399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399#issuecomment-338746320
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It just occurred to me: since @edolstra doesn't want to backport the `sha256` that was added to `builtins.fetchTarball` in 1.12, what if we just somehow replaced the implementation of `fetchTarball` in Nix 1.11 with the code that uses `<nix>`? Then you could just do:
```
assert (
  ((builtins.compareVersion "1.11.16" builtins.nixVersion) >= 0)
  || ((builtins.match "^1[.]12.*$" builtins.nixVersion) != null));

{ rev, sha256 }:

builtins.fetchTarball {
  url = "https://github.com/NixOS/nixpkgs/archive/${rev}.tar.gz";
  inherit sha256;
}
```
and it would work on both Nix 1.11 and 1.12.

EDIT: actually, in light of the fact that the `<nix>` solution fails in the case where Nix was built from source, I think the ideal option is probably just for someone to backport the code.
