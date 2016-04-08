From: "larkery" <larkery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Accessible documentation
Date: Fri, 08 Apr 2016 13:56:23 +0000
Message-ID: <11499.c207442050@nixpkgs.nixlore.dev>
In-Reply-To: <11499@nixpkgs.nixlore.dev>
References: <11499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11499#issuecomment-207442050
X-GitHub-Login: larkery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had a poke around in the source and see that it would require changes to nix and hence a global rebuild, which is not on the cards for me to consider today.

However, for any other interested readers, the [buildEnv in nixpkgs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/buildenv/default.nix) _does_ have this facility, via `postBuild`, and the comment at the top claims it will one day be merged back into nix.

It seems that a user-level solution will then be to package up a few commands for generating indexes (e.g. for texinfo), and then to glue them to user environments built with `pkgs.buildEnv` using the `postBuild` argument. This does prevent use of `nix-env` for convenient installation at the shell; I guess I could define my own `nix-env` which edits a derivation for me to achieve same efect.

I do not know about the system profile equivalent.
