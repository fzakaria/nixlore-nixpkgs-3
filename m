From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-utils: fix build recipe
Date: Mon, 21 Aug 2017 17:18:03 +0000
Message-ID: <28007.c323802531@nixpkgs.nixlore.dev>
In-Reply-To: <28007@nixpkgs.nixlore.dev>
References: <28007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28007#issuecomment-323802531
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It gets called from https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/grow-partition.nix#L36 if you are have `autoResize` option turned on for a filesystem.

I still think it's needed there, so we should fix the symlink if it's broken.
