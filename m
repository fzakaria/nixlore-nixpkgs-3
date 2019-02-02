From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim-addon-nix seems to no longer work with neovim
Date: Sat, 02 Feb 2019 12:31:02 +0000
Message-ID: <54585.c459961502@nixpkgs.nixlore.dev>
In-Reply-To: <54585@nixpkgs.nixlore.dev>
References: <54585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54585#issuecomment-459961502
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only reason why VAM goes online is missing dependencies.
If it wants to download a plugin because a plugin requests it (eg by addon-info.json)
then it downloads vim-pi to and the plugin. vim-pi maps a plugin name a to repository source.
In rare cases some additional post hooks are defined.

So I suggest removing all plugins, trying to build the plugin with VAM only to see whether it works, then adding one plugin after the next to find out which one is missing dependencies / source.

The vimrc nix implementation manually registers plugins and nix store paths to make VAM avoid downloading the plugins.

In my personal case it looks like this:
https://mawercer.de/tmp/tmp/sample.vim
