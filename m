From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: depending on derivation (built with Meson): derivation not added to PKG_CONFIG_PATH; derivation's own PKG_CONFIG_PATH not inherited
Date: Mon, 06 Aug 2018 20:53:19 +0000
Message-ID: <44515.c410849452@nixpkgs.nixlore.dev>
In-Reply-To: <44515@nixpkgs.nixlore.dev>
References: <44515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44515#issuecomment-410849452
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't know about nix.conf - this opens up a whole bunch of options for me thanks :)

Build fixed by adding a patchPhase with patchShebangs [here](https://github.com/siriobalmelli/nonlibc/blob/c07f7a58b96fb1d5ec794e25babf7743c7380b5f/default.nix#L56) - it now builds in sandbox mode 👍 

... still failing to propagate liburcu though.
But hey - progress.

All the help is very appreciated!
