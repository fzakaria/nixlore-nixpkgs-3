From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a nixos-stable channel
Date: Wed, 06 May 2020 21:51:16 +0000
Message-ID: <87124.c624910212@nixpkgs.nixlore.dev>
In-Reply-To: <87124@nixpkgs.nixlore.dev>
References: <87124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87124#issuecomment-624910212
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might also simplify installation, as one might just add "nixos-stable" as a channel instead of figuring out which channel is actually stable. Setting `system.stateVersion` properly (the default generated configuration.nix does) should prevent most breakages that might be caused by automatically jumping to a next stable release.

This will also allow to use an older CD to always install a newer NixOS version automagically as long as the tooling stays similar and the user updates the channel with `nix-channel --update` (or was it `--upgrade`? I'm not using channels much, so I can't tell)
