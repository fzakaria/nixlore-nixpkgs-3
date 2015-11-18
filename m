From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixed hostId on installation media
Date: Wed, 18 Nov 2015 03:20:38 +0000
Message-ID: <11085.c157591692@nixpkgs.nixlore.dev>
In-Reply-To: <11085@nixpkgs.nixlore.dev>
References: <11085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11085#issuecomment-157591692
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose the right way to do this, is to generate the a unique hostid manually prior setting up ZFS. This should be documented better and the fact that you need to override using `mkForce`.

@wizeman the error for nixos-rebuild is at here: https://github.com/NixOS/nixpkgs/issues/11091

It's more general than just the hostId. It affects the live cd entirely and that means something is seriously broken if I can't do something as fundamental as nixos-rebuild.

By the way if the hostId does change, is there a way to make ZFS refresh its hostid cache?
