From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg programs missing from "command-not-found"
Date: Tue, 29 Dec 2015 12:58:35 +0000
Message-ID: <11996.c167783378@nixpkgs.nixlore.dev>
In-Reply-To: <11996@nixpkgs.nixlore.dev>
References: <11996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11996#issuecomment-167783378
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect some of these aren't even built on Hydra.

> What do you suggest we do? Adding to the explicit platform list or the generator script?

Probably, but I can't write perl myself. The `xf86*` packages don't seem to make sense on Darwin, but most of the rest could get `platforms.unix` by default. We could then override some cases manually in `overrides.nix`.
