From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkFarmFromDrvs: Add a trivial builder to create a linkFarm from a list of derivations
Date: Tue, 01 Oct 2019 07:42:13 +0000
Message-ID: <70154.c536911976@nixpkgs.nixlore.dev>
In-Reply-To: <70154@nixpkgs.nixlore.dev>
References: <70154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70154#issuecomment-536911976
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Thanks for taking a look at this.

`linkFarm` is the name of one of the trivial builders currently in nixpkgs:

https://github.com/NixOS/nixpkgs/blob/6b11080f9f88c9cc3d0037fe73720bc434e93542/pkgs/build-support/trivial-builders.nix#L294-L312

I'm using `linkFarm` in the title and description of this PR to describe the output of a derivation created with the `linkFarm` function.  Although I agree that this is not a widely-used term and I'd be happy to change it if it is confusing.

This PR adds an additional helper function called `linkFarmFromDrvs` that wraps `linkFarm` and makes it a little easier to use in the common case.
