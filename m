From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd.services.<foo>.path and buildInput hooks?
Date: Tue, 07 Feb 2017 20:10:38 +0000
Message-ID: <22498.c278125136@nixpkgs.nixlore.dev>
In-Reply-To: <22498@nixpkgs.nixlore.dev>
References: <22498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22498#issuecomment-278125136
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this feels like part of the broader build vs. run question. It also arises when we talk about the uses for `nix-shell` as a general-purpose dev environment vs. as a mechanism for debugging nix builds. It feels like we should start talking about how to separate things like `PYTHONPATH` which are useful for execution and other things like autoreconf buildhooks that are only used for building.

cc @edolstra since there was a lot of talk about the new Nix command-line interface and the various uses for `nix-shell`.
