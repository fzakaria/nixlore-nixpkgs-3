From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve vim support for *.nix
Date: Sun, 16 Nov 2014 18:45:57 +0000
Message-ID: <4662.c63232311@nixpkgs.nixlore.dev>
In-Reply-To: <4662@nixpkgs.nixlore.dev>
References: <4662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4662#issuecomment-63232311
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eg vim-addon-nix does syntax checking which is uncommon for "vim" to do it on its own the way "I think its best" - other people might be using other solutions such as syntastic or vim-addon-syntax-checker or something else. For this reason forcing unexpected behaviour could be "nice" but could be offending to some people. nixos is not my project so I don't feel strong enough force such things on others. Maybe somebody should provide a third way neither using Pathogen nor VAM but activating all plugins when starting by symlinking them all to one rtp which gets activated automatically ?
Then you could be doing systemtPackages = (vim.withPlugins ["vim-addon-nix"]) ?

The pathogen code already does the symlinking. the vim_configurable already has some code finding plugins in .nix-profile directories. Thus this 3rd way to activate plugins should be trivial to implement by people who want it ..
