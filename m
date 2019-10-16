From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Split pinentry flavors and enable udisks2 on install media again
Date: Wed, 16 Oct 2019 18:14:54 +0000
Message-ID: <71095.c542826924@nixpkgs.nixlore.dev>
In-Reply-To: <71095@nixpkgs.nixlore.dev>
References: <71095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71095#issuecomment-542826924
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the eval error, that was in `nixos/modules/config/no-x-libs.nix`. IMHO we can now remove this override, because `pinentry.out` now only contains `ncurses`.

We use `qt5.mkDerivation` if `qt` is an enabled flavour - this has a similar effect with fixing in case of multiple qt versions - the `pinentry-qt` binary is wrapped.
