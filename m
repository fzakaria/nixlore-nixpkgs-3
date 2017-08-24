From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrap a nix store in a docker image
Date: Thu, 24 Aug 2017 15:24:34 +0000
Message-ID: <28535.c324669193@nixpkgs.nixlore.dev>
In-Reply-To: <28535@nixpkgs.nixlore.dev>
References: <28535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28535#issuecomment-324669193
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might make sense to split `nixos-prepare-root` from the stuff that just prepares a Nix store and registers packages in it. Then `nix-prepare-root` could be used for non-NixOS images, and `nixos-prepare-root` would overlay `/etc/NIXOS`, set up the system profile, and other NixOS-specific stuff.
