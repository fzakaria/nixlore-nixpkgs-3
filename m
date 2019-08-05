From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim-terraform plugin breaks neovim's manifest generation.
Date: Mon, 05 Aug 2019 17:21:50 +0000
Message-ID: <65894.c518322769@nixpkgs.nixlore.dev>
In-Reply-To: <65894@nixpkgs.nixlore.dev>
References: <65894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65894#issuecomment-518322769
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could it be that we don't have syntax enabled in the minimal configuration?

Apparently that group is defined in [filetype.vim](https://github.com/neovim/neovim/blob/7e8dbb5958505f5b5960add91a032cd1de26586a/runtime/filetype.vim) which does not get loaded if you have disabled both syntax highlighting and filetype detection.

I'm still not quite sure what's happening though, since neovim is supposed to (`:help initialization`) enable both of them except if you explicitly disable them.
