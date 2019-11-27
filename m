From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No colour in alacritty when installed via `configuration.nix`
Date: Wed, 27 Nov 2019 17:14:18 +0000
Message-ID: <71300.c559177712@nixpkgs.nixlore.dev>
In-Reply-To: <71300@nixpkgs.nixlore.dev>
References: <71300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71300#issuecomment-559177712
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/71300#issuecomment-559143237 sounds like a very very accurate evaluation to me. But I don't think we should touch the global nixos environment just because it doesn't continue to recurse after it finds an invalid path. Additionally, I don't think there's anything we could do in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/terminfo.nix to change this.

You should probably take issue with the upstream project.
I guess what you could do for now is revert https://github.com/neovim/unibilium/pull/12 as a downstream patch also.
