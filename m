From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Something between 125ffff..d458029 broke xterm
Date: Sun, 24 Jul 2016 19:10:26 +0000
Message-ID: <17170.c234795911@nixpkgs.nixlore.dev>
In-Reply-To: <17170@nixpkgs.nixlore.dev>
References: <17170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17170#issuecomment-234795911
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did:
- `nix-shell -p dtach -p neovim --pure`
- `dtach -A /tmp/vim nvim` inside the spawned shell

That worked for me. Setting `set ft=mail` worked as well. Note that this does not load the vimrc.

Calling `nvim -u /nix/store/89cx9lx88vcp4hksfv17x2wk1jglsz9s-vimrc` inside the `dtach` worked as well.
