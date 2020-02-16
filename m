From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shorewall: fix warnings due to types.loaOf being deprecated
Date: Sun, 16 Feb 2020 10:53:30 +0000
Message-ID: <80154.c586692338@nixpkgs.nixlore.dev>
In-Reply-To: <80154@nixpkgs.nixlore.dev>
References: <80154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80154#issuecomment-586692338
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed it evals with
```
$ nix-instantiate ./nixos --arg configuration '{ boot.isContainer = true; services.shorewall = { enable = true; configs.test = "test"; };}' -A system
$ nix-instantiate ./nixos --arg configuration '{ boot.isContainer = true; services.shorewall6 = { enable = true; configs.test = "test"; };}' -A system
```
