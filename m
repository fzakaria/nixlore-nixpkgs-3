From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Feature/mingw fixes
Date: Tue, 17 Jul 2018 07:08:42 +0000
Message-ID: <43559.r137698442@nixpkgs.nixlore.dev>
In-Reply-To: <43559@nixpkgs.nixlore.dev>
References: <43559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43559#pullrequestreview-137698442
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

IMHO, this  goes into the wrong direction. The right solution is not to list Haskell packages in `buildInputs` *at all*. They don't belong there because the generic builder has no clue how to use them anyway. Similarly, one could argue that C libraries required by the Haskell build mustn't be included in `buildInputs` either because it's imperative that Cabal finds them through explicitly configured search paths -- not through some magic `$NIX_XYZ` variables that don't exist outside of the Nix builder.

Arguably, `buildInputs` should be empty except for `build-tools` that can be discovered through `$PATH`.
