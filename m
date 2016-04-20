From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs/NixOS jobset bloat
Date: Wed, 20 Apr 2016 11:42:12 +0000
Message-ID: <12203.c212392210@nixpkgs.nixlore.dev>
In-Reply-To: <12203@nixpkgs.nixlore.dev>
References: <12203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12203#issuecomment-212392210
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two things were implemented by Eelco and Rob:
- Hydra masterwas moved to Hetzner (now using SSD instead of huge HDD)
- Hydra now pushes/pulls directly from/to binary cache to build packages (so the master just runs the queue runner and evaluator)

I've had a [quick discussion](https://botbot.me/freenode/nixos/2016-03-25/?msg=62897571&page=4) with Eelco on #nixos channel about `nixpkgs-complete` where it would build all the language packages every few days. This way it's not that intensive for Hydra but the packages still don't bitrot.
