From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: packageOverrides in ~/.nixpkgs/config.nix overwrites /etc/nixos/configuration.nix
Date: Sun, 29 Jan 2017 17:06:01 +0000
Message-ID: <22259.c275928298@nixpkgs.nixlore.dev>
In-Reply-To: <22259@nixpkgs.nixlore.dev>
References: <22259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22259#issuecomment-275928298
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env` by itself knows nothing about `/etc/nixos/configuration.nix`, which seems OK to me &ndash; that way it works more similarly on NixOS and elsewhere. The value for the currently running system isn't normally stored anywhere, too.

I just share the stuff "manually", i.e. I have `/etc/nixos/nixpkgs-config.nix` that is used by `configuration.nix` and I symlink that from `~/.nixpkgs/config.nix`. (For systems used by multiple humans you could import and modify it instead.)  I'm not very fond of "merges magically", because I don't think there's any simple merging function that would satisfy most people.
