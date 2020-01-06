From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vim-plugins: turn filetype and syntax before sourcing the plugins
Date: Mon, 06 Jan 2020 23:45:12 +0000
Message-ID: <77143.c571365099@nixpkgs.nixlore.dev>
In-Reply-To: <77143@nixpkgs.nixlore.dev>
References: <77143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77143#issuecomment-571365099
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the following implementation with the `vim-terraform` plugin since it's the only one that falls on me if filetype was not enabled properly at the right time.
```
# Pathogen
nix-build -I nixpkgs=. -E 'with import <nixpkgs> {}; neovim.override { configure = { pathogen.pluginNames = [ "vim-terraform" ]; }; }' --show-trace

# VAM
nix-build -I nixpkgs=. -E 'with import <nixpkgs> {}; neovim.override { configure = { vam.pluginDictionaries = [ "vim-terraform" ]; }; }' --show-trace 
```
All the above-compiled vim were then tested by opening a Terraform file, I see no errors and the filetype is set correctly to `terraform` instead of `tf`.

I was not able to verify that vim-terraform is able to load correctly with the native plugins (I'm not sure how that even works), so I left that implementation unchanged by adding the `filetype indent plugin on | syn on` at the end of the implementation. I tried with the following command
```
nix-build -I nixpkgs=. -E 'with import <nixpkgs> {}; neovim.override { configure = { packages.myVimPackage = { start = [ "vim-terraform" ]; }; }; }' --show-trace
```
