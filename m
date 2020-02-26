From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: obfuscate stateVersion to discourage modification
Date: Wed, 26 Feb 2020 17:41:28 +0000
Message-ID: <80907.c591551894@nixpkgs.nixlore.dev>
In-Reply-To: <80907@nixpkgs.nixlore.dev>
References: <80907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80907#issuecomment-591551894
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not in favor of this since it makes it harder to understand the configuration (i.e. if I see `system.stateVersion = lib.nixos.decodeStateVersion 2989` I'll have a hard time figuring out exactly what that does). Also, it's actually perfectly legal to change `system.stateVersion` if you're willing to deal with the consequences (e.g. your Postgres version changing).

Regardless, we shouldn't have `lib/nixos.nix`. `lib` should be largely NixOS-independent. It definitely shouldn't have functions that are only useful in the implementation of one particular NixOS option.

:+1: on validating the value of `system.stateVersion`.
