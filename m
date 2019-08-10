From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim-terraform plugin breaks neovim's manifest generation.
Date: Sat, 10 Aug 2019 21:33:20 +0000
Message-ID: <65894.c520181193@nixpkgs.nixlore.dev>
In-Reply-To: <65894@nixpkgs.nixlore.dev>
References: <65894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65894#issuecomment-520181193
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does, but only _after_ the `vimrc` is loaded: https://github.com/neovim/neovim/pull/6596

> Perhaps the conclusion is that we simply should not advise users to remove filetype/syntax calls from their configs. The main utility of the existing logic is for users without configs.

The fix is to move `syntax on` before the plugins in the generated config. In fact, unlike most plugin managers, for some reason `vam` recommends doing `filetype` before plugin load as well: https://github.com/MarcWeber/vim-addon-manager/tree/d9e865f3c2de5d9b7eabbc976f606cf1b89e29ea#recommended-setup
