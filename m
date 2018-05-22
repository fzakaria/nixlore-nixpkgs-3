From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: restore ability to override python for modules
Date: Tue, 22 May 2018 13:35:21 +0000
Message-ID: <40920.c390992116@nixpkgs.nixlore.dev>
In-Reply-To: <40920@nixpkgs.nixlore.dev>
References: <40920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40920#issuecomment-390992116
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems as the issue doesn't exist in neovim as it allows an extra property named `pythonDependencies` to specify additional python modules (see `pkgs/applications/editors/neovim/wrapper.nix` line `33`)

> There might be user who don't want the python passed to during build time and instead use the python set by virtualenv/nix-shell. Is there a better way to distinguish the python version used by vim internally from the python executable in $PATH?

When you build the code for `vim_configurbale` I posted above with VIM 8.0 everything works perfectly fine which means that the `python` derivation from the override was used for vim modules previously. 

First of all the question is *when* do we want to use Python from the derivation and when the one from $PATH? Unfortunately I don't know too much about Vim's internals, so I'm not sure if there's an easy way to fix this :sweat_smile:
