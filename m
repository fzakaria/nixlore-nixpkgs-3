From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_PATH is polluted when setting nix.nixPath
Date: Mon, 07 Dec 2020 16:51:46 +0000
Message-ID: <55273.c740042302@nixpkgs.nixlore.dev>
In-Reply-To: <55273@nixpkgs.nixlore.dev>
References: <55273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55273#issuecomment-740042302
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh boy, the description of my experiment was flawed, and that made it more confusing.

> Login as `root` and the added line for `environment.extraInit` takes effect, login as a regular user, and it does not.

This is not correct. It is true for the following: login as `user1` and the line takes effect, `su user 2` and the line does not. This is due to [`__NIXOS_SET_ENVIRONMENT_DONE`](https://github.com/NixOS/nixpkgs/blob/f70e16600e5005552df8b3a279d6a5db47ed0334/nixos/modules/config/shells-environment.nix#L191).

In any case I still perceive the behavior as broken. At first I thought about fixing this the straightforward way and just also check `-z $NIX_PATH`. But then we still have the inconsistency when creating new shells depending on whether they inherit the environment. It's tricky...
