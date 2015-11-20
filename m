From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixed hostId on installation media
Date: Fri, 20 Nov 2015 20:55:17 +0000
Message-ID: <11085.c158521310@nixpkgs.nixlore.dev>
In-Reply-To: <11085@nixpkgs.nixlore.dev>
References: <11085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11085#issuecomment-158521310
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suppose the right way to do this, is to generate the a unique hostid manually prior setting up ZFS. This should be documented better and the fact that you need to override using `mkForce`.

Instead of documenting that the user has to use `mkForce`, we should change [1] to use `mkDefault`.

[1] https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/base.nix#L53
