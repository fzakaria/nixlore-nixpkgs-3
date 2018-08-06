From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: depending on derivation (built with Meson): derivation not added to PKG_CONFIG_PATH; derivation's own PKG_CONFIG_PATH not inherited
Date: Mon, 06 Aug 2018 23:11:32 +0000
Message-ID: <44515.c410881350@nixpkgs.nixlore.dev>
In-Reply-To: <44515@nixpkgs.nixlore.dev>
References: <44515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44515#issuecomment-410881350
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you - that's what I was missing.
Fixed [in this commit](https://github.com/siriobalmelli/nonlibc/commit/b1ce91fafc7f477231803979edb12e08fe8ece7b)

Specifically - clobbering `fixupPhase` broke dependency propagation and stripping paths from binaries etc.

It seems like all the other phases in [setup.sh](https://github.com/NixOS/nixpkgs/blob/8397411b4011cc5cd78f629e91b7635898e466d5/pkgs/stdenv/generic/setup.sh#L993) are Makefile-specific, so I will continue overriding those.

Again thanks so much for the assistance.
