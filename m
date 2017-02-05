From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: fix amazonka package suite dependencies
Date: Sun, 05 Feb 2017 20:55:53 +0000
Message-ID: <22143.c277548571@nixpkgs.nixlore.dev>
In-Reply-To: <22143@nixpkgs.nixlore.dev>
References: <22143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22143#issuecomment-277548571
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "amazonka*_1_4_5" entries exist because the package set contains (a) all packages mandated in the latest version of LTS-7.x without a version suffix and (b) the latest version of every package on Hackage *with* a version suffix (unless (a) and (b) happen to be identical).

There is no easy solution for your problem, I'm afraid. You could write explicit overrides for all packages involved into `configuration-common.nix`, but doing this (and keeping it up-to-date) is obviously going to be a crazy effort.

My recommendation would be to use the amazonka version that's in LTS 7.x.
