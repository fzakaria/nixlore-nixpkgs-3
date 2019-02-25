From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decide on a single vim plugin infrastructure
Date: Mon, 25 Feb 2019 11:53:51 +0000
Message-ID: <56338.c466984094@nixpkgs.nixlore.dev>
In-Reply-To: <56338@nixpkgs.nixlore.dev>
References: <56338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56338#issuecomment-466984094
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you mean with "unable to make [it] work"? Did you re-try recently? I don't use go so I can't test properly, but I built a neovim with `vim-go` using packages:

```
nix-build -E 'with (import ./. {}); neovim.override { configure = { packages.pkg.start = [ vimPlugins.vim-go ]; }; }'
```

And was able to at least access the help pages of the commands vim-go adds.
