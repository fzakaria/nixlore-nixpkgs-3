From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapNeovim: consolidate makeWrapper arguments and more
Date: Fri, 31 Jul 2020 08:42:03 +0000
Message-ID: <88110.c667008506@nixpkgs.nixlore.dev>
In-Reply-To: <88110@nixpkgs.nixlore.dev>
References: <88110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88110#issuecomment-667008506
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I double checked the executable to be working and this is how it's wrapper looks like:

```
#! /nix/store/58in3hsawf6g1adx99sphi460nzmaqxq-bash-4.4-p23/bin/bash -e
export GEM_HOME='/nix/store/cg1ndvqjfrjfn0mshk44mql6w3b6v84r-neovim-ruby-env/lib/ruby/gems/2.6.0'
export PATH=$PATH${PATH:+':'}'/nix/store/cg1ndvqjfrjfn0mshk44mql6w3b6v84r-neovim-ruby-env/bin'
export NVIM_SYSTEM_RPLUGIN_MANIFEST='/nix/store/mxahv8pbnsqf2ac25ndwk57nh6xdz8gr-neovim-0.4.3/rplugin.vim'
exec -a "$0" "/nix/store/fy3n7a7s2nxyrdlxfyvck9fckcpqgi5c-neovim-unwrapped-0.4.3/bin/nvim"  '--cmd' 'let g:loaded_node_provider=1' '--cmd' 'let g:python_host_prog='\''/nix/store/mxahv8pbnsqf2ac25ndwk57nh6xdz8gr-neovim-0.4.3/bin/nvim-python'\''' '--cmd' 'let g:python3_host_prog='\''/nix/store/mxahv8pbnsqf2ac25ndwk57nh6xdz8gr-neovim-0.4.3/bin/nvim-python3'\''' '--cmd' 'let g:ruby_host_prog='\''/nix/store/mxahv8pbnsqf2ac25ndwk57nh6xdz8gr-neovim-0.4.3/bin/nvim-ruby'\''' -u /nix/store/ihmncivvbb6m0myzravv0i4pxk8v030h-vimrc "$@"
```
