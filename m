From: "thinkingofmaud" <thinkingofmaud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Read only nix store coupled with NPM global installations
Date: Tue, 23 Feb 2016 03:41:22 +0000
Message-ID: <3393.c187510024@nixpkgs.nixlore.dev>
In-Reply-To: <3393@nixpkgs.nixlore.dev>
References: <3393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3393#issuecomment-187510024
X-GitHub-Login: thinkingofmaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

npm2nix works on global packages? npm already manages dependencies. Sure, nix is much more powerful, but I think it's best to use npm to manage npm packages.

I'm using vagrant with the following provision script, to use the latest version of nodejs and to install the coffee repl. You may use it.

``` bash
nix-channel --add https://nixos.org/channels/nixpkgs-unstable
nix-channel --update
nix-env -i nodejs git
nix-collect-garbage
npm config set prefix '~/mutable_node_modules'
npm install -g coffee-script
ln -s ~/mutable_node_modules/bin/ ~/bin
```
