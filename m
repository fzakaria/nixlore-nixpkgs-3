From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hidden state with vim_configurable package
Date: Mon, 17 Dec 2012 22:26:46 +0000
Message-ID: <220.c11464705@nixpkgs.nixlore.dev>
In-Reply-To: <220@nixpkgs.nixlore.dev>
References: <220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220#issuecomment-11464705
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's something strange happening here, but I don't think it's due to vim.python (and it's definitely not due to nixpkgs config being saved somewhere). https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/configurable.nix#L49 has: `pythonSupport    = config.vim.python or true;`, which means that if vim.python is not set it defaults to true. Perhaps vim_configurable needs some other flag for python support to be on? @MarcWeber ?

I'll try to reproduce this later.
