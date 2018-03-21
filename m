From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Experimenting with submodules in nixpkgs
Date: Wed, 21 Mar 2018 06:31:09 +0000
Message-ID: <37527.c374844373@nixpkgs.nixlore.dev>
In-Reply-To: <37527@nixpkgs.nixlore.dev>
References: <37527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37527#issuecomment-374844373
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for looking into this. There are pros and cons to using submodules.

> These changes add support to nixpkgs for using git submodules in the nixpkgs git repository to find sources for derivations. This uses builtins.fetchgit to remove the need to specify a sha256, while still maintaining complete reproducibility.

With `buildins.fetchGit` you do not need a hash with a local checkout of the submodule (e.g. when editing). But, when have committed and pushed a certain version, ~~`.gitmodules`~~ the submodule path will contain a revision.

The advantages you've listed are nice ones. If we would move not just the source but an expression in a submodule, we get the added benefit of being able to set up different permissions, although it also has a clear disadvantage: not being able to see all expressions directly. Simply initializing all submodules is not an option as it takes to long.
