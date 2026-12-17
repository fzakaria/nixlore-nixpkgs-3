From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: installation fails with '.../share/applications/nvim.desktop': No such file or directory
Date: Thu, 17 Dec 2026 08:28:23 +0000
Message-ID: <603517.c7800004825@nixpkgs.nixlore.dev>
In-Reply-To: <603517@nixpkgs.nixlore.dev>
References: <603517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603517#issuecomment-7800004825
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Home-manager uses nixpkgs' `wrapNeovimUnstable`, which has to be updated to be compatible with the latest Neovim version. It is in `nixos-unstable`, but home-manager uses your system `pkgs` and not `pkgs-unstable`

https://github.com/nix-community/home-manager/blob/8427ce843886296bcba163ed3c6ed4368a676362/modules/programs/neovim/default.nix#L519

I only see these solutions:
- Wrap `neovim-unwrapped` in a simple wrapper that just renames the `.desktop` file
- Switch everything to nixos-unstable (despite the name, it is very stable. "Unstable" here means that breaking changes come without warnings. Neovim 0.13 is a breaking change, so we cannot backport it)
- Use out-of-tree solution like [`nix-wrapper-modules`](https://github.com/nix-community/nix-wrapper-modules) or [`nixvim`](https://github.com/nix-community/nixvim)
