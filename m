From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: setup self-referential symlink
Date: Sat, 05 May 2018 21:23:34 +0000
Message-ID: <39682.c386835970@nixpkgs.nixlore.dev>
In-Reply-To: <39682@nixpkgs.nixlore.dev>
References: <39682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39682#issuecomment-386835970
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right now I think you can just add a separate channel for nixpkgs: [...]

I think current `NIX_PATH` order would not allow that.

> Maybe there is a simple fix?

One proposed in this pull request :-)

Kidding. I think changing `NIX_PATH` `nixpkgs` entry to `/nix/var/nix/profiles/per-user/root/channels/nixos` (i.e. removing `/nixpkgs` suffix) should also work.
