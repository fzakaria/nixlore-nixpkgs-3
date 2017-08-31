From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install --chroot ignored
Date: Thu, 31 Aug 2017 01:36:33 +0000
Message-ID: <28251.c326164506@nixpkgs.nixlore.dev>
In-Reply-To: <28251@nixpkgs.nixlore.dev>
References: <28251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28251#issuecomment-326164506
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I'm looking at this now. I'm not entirely clear on the flag's purpose, so it's hard for me to add it back (even looking at the old code), and it doesn't really appear to be documented except that it gets mentioned in the manual once in passing. Can someone elaborate on what it's for and what it's guarding against? That'll make it much easier for me to add it back.

Edit: the commit message [here](https://github.com/NixOS/nixpkgs/commit/3ef8d6ad5c33a0bc9d0350155c19cac757ca16dc) clarifies some of it. I guess it's chroot + some bind mounts to make the chroot usable? It feels a little odd to stick that under `nixos-install` but I guess I should replicate that behavior.
