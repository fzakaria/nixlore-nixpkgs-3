From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tor browser can not be download
Date: Sun, 28 May 2017 17:04:26 +0000
Message-ID: <26184.c304527106@nixpkgs.nixlore.dev>
In-Reply-To: <26184@nixpkgs.nixlore.dev>
References: <26184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26184#issuecomment-304527106
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those warnings can be safely ignored.

`nix-env` should update torbrowser as normal; I'll add the urls you provided to those used to get the bundle, so it should work more smoothly in the future.

There's nothing special about `nix-prefetch-url`, it simply puts the file at the end of the url into your software store. It does not change the url used by `nix-env`. Certain build artefacts are content-addressed, so Nix won't do anything if it finds a file with the declared checksum already in the store. See "fixed-output derivations" in the Nix manual for details.
