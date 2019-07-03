From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Difference between weechat and weechat-unwrapped is unclear
Date: Wed, 03 Jul 2019 05:31:30 +0000
Message-ID: <64158.c507944349@nixpkgs.nixlore.dev>
In-Reply-To: <64158@nixpkgs.nixlore.dev>
References: <64158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64158#issuecomment-507944349
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The X / X-unwrapped is a common scheme in nixpkgs to differentiate the "naked" software ("unwrapped") and the software with its necessary/expected ecosystem (plugins).
The disctinction between the 2 is done to prevent from having to rebuild the original software when changing a small parameter. This "naked"/orginal software remains unchanged while the wrapped one will be rebuilt (usually symlinkg different store paths) upon ,e.g., plugin addition/deletion, which is much faster.
I remember being confused a lot by this when starting nixos so I encourage documenting this. I also wish it would have been called X/X-wrapped rather than the other way around (X should refer to a pristine X else it's decieving IMO, but I understand the current way: people running X expect it to behave as X so name it X).
You can look at all-packages.nix for wrapNeovim / neovim /neovim-unwrapped for instance
