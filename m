From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add initialHashedPasswordFile option
Date: Mon, 21 Dec 2026 02:29:48 +0000
Message-ID: <359104.c7899642191@nixpkgs.nixlore.dev>
In-Reply-To: <359104@nixpkgs.nixlore.dev>
References: <359104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359104#issuecomment-7899642191
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice to have the `initialHashedPasswordFile` option when defining a user.

My understanding based on the documentation of the option is that `hashedPasswordFile` essentially functions as `initalHashedPasswordFile` when using `mutableUsers = true`. With impermanence, I think you just need to persist the correct file for changes not to be overrode when updating the system.

https://github.com/NixOS/nixpkgs/blob/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6/nixos/modules/config/users-groups.nix#L101-L106
