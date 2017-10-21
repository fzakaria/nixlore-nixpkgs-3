From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `NIX_PATH`-free `nixpkgs`
Date: Sat, 21 Oct 2017 10:32:17 +0000
Message-ID: <30399.c338381829@nixpkgs.nixlore.dev>
In-Reply-To: <30399@nixpkgs.nixlore.dev>
References: <30399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399#issuecomment-338381829
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are two downsides to this approach:

- it doesn't work on non-Nix bootstrapped Nix (for example Nix installed from gentoo)
- it needs bootstrap script in each repo

We use something like the following: https://github.com/input-output-hk/iohk-ops/blob/develop/fetch-nixpkgs.nix

All of this will be superseeded by Nix 1.12, so it would be good to know if that's coming soon before merging this.
