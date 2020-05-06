From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add my .vimrc straight to config file?
Date: Wed, 06 May 2020 23:30:54 +0000
Message-ID: <26754.c624944033@nixpkgs.nixlore.dev>
In-Reply-To: <26754@nixpkgs.nixlore.dev>
References: <26754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26754#issuecomment-624944033
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bjornfor Could you please elaborate on this? Say I want to manage my neovim and all its config via nix expressions. The standard procedure to make a `stdenv.mkDerivation`? I can use my own build script to install my own package manager to manage plugins and then somehow symlink the init file to the proper path?

@adithyaov  I was thinking on doing something like this. Did you came up with a solution for this?

The thing is I like the declarative (and immutable) way of handling some configurations like zsh, tmux, or wm which are configs that I don't change often. But Vim is another beast, I change a lot my vimrc, just to try a plugin, or adding a command or a map for a project I'm working on, etc.

Is there anyway to have vimrc to be copied to the user's `$HOME` at the install process (and then supposedly be erased when the package is removed from the `systemPackages` option).

~~Currently I'm using the `environment.etc` option to setup a "default" configuration which I then extend in my user folder imperatively.~~

EDIT: Actually I didn't managed to setup etc like that because I wanted to load some plugins too. I don't know if the vim wrapper allows something like "if user has vimrc, load that instead of nixos vimrc".
