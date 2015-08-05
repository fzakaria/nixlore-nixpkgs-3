From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 14.12 bootstrapping problems when using nix-1.9
Date: Wed, 05 Aug 2015 09:29:33 +0000
Message-ID: <9105.c127932377@nixpkgs.nixlore.dev>
In-Reply-To: <9105@nixpkgs.nixlore.dev>
References: <9105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9105#issuecomment-127932377
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this was fixed in master in 3d7f66e955b64735a6881c9d0fc36ede45f5168e. This problem should also only occur with Nix 1.9 (because it made fetchurl run in a chroot), but 1.8 is the default in NixOS 14.12. A workaround on 1.9 is to set `build-use-chroot` to `relaxed`.
