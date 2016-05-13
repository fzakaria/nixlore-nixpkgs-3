From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.27.1 -> 2.28
Date: Fri, 13 May 2016 20:08:29 +0000
Message-ID: <15048.c219146633@nixpkgs.nixlore.dev>
In-Reply-To: <15048@nixpkgs.nixlore.dev>
References: <15048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15048#issuecomment-219146633
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat fetchurl [already picks the strongest hash](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/default.nix#L118). We can change fetchurl so that it only tries to use hash types that the current Nix version supports. In that case, supplying both sha256 and sha512 hashes to fetchurl allows old and new Nixs to evaluate the derivation:

Proposed changes to fetchurl would do this when both sha256 and sha512 are specified:
- Old Nix: fetchurl will see that Nix is older than 1.11 and not use sha512, will fall back to sha256, no rebuild.
- New Nix: fetchurl will see that Nix is new enough to have sha512 and use it, will rebuild.

I'm OK with causing rebuilds when we use a stronger hash type, my main concern is backwards compatibility. I can put in a PR to make fetchurl work like this (instead of [throwing an assert](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/default.nix#L90)) if this sounds OK.
