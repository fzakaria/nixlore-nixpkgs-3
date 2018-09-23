From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: set nixos in nixPath
Date: Sun, 23 Sep 2018 18:41:24 +0000
Message-ID: <47206.c423837851@nixpkgs.nixlore.dev>
In-Reply-To: <47206@nixpkgs.nixlore.dev>
References: <47206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47206#issuecomment-423837851
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixos == nixpkgs`, is this by design?

Yes I think that makes sense here.

The original Nix 1.0 commands would read the directory for ```$HOME/.nix-defexpr/channels``` and set ```nixos=$HOME/.nix-defexpr/channels/nixos``` and ```nixpkgs=$HOME/.nix-defexpr/channels/nixpkgs```. This doesn't happen with the Nix 2.0 commands like ```nix run```. I think this is by design. Either way it seems easiest to just do it this way for now.
