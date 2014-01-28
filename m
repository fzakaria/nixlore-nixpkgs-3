From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: add support for altcoins, add litecoin, namecoin and dogecoin, add nixos module
Date: Tue, 28 Jan 2014 10:33:07 +0000
Message-ID: <1375.c33466953@nixpkgs.nixlore.dev>
In-Reply-To: <1375@nixpkgs.nixlore.dev>
References: <1375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1375#issuecomment-33466953
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I did some re-organization.  See my pkgs/bitcoin/altcoin_support branch at https://github.com/falsifian/nixpkgs/tree/pkgs/bitcoin/altcoin_support

For example, nix-build -A bitcoin.headless or nix-build -A bitcoin.gui.

I haven't really tested anything except very briefly ppcoin.headless.

Here's what I did:

I made a file called build_bitcoin.nix that contains the generic code for building both a headless and a gui version.  I tried to avoid duplicating code, but to be honest I'd rather go back to having two separate expressions (headless and gui) like offlinehacker's original commit, since the build instructions seem to be completely different.

I noticed that building the gui doesn't cause the headless version to be build, so I opted to make *coin.headless options -- instead, the bitcoin builder expression produces two separate derivations.  See my example nix-build commands above.
