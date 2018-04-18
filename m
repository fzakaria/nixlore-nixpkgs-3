From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim pager prevents the automatic update of plugins requires typing
Date: Wed, 18 Apr 2018 01:36:17 +0000
Message-ID: <38748.c382215865@nixpkgs.nixlore.dev>
In-Reply-To: <38748@nixpkgs.nixlore.dev>
References: <38748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38748#issuecomment-382215865
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mic92 I rebased the branch on master and ran `nix-shell -I nixpkgs=. -p vimPlugins.pluginnames2nix --command "vim-plugin-names-to-nix +'w result' +qall"` but I still have the problem

```
fetching https://github.com/google/vim-codefmt
fetching https://github.com/google/vim-jsonnet
-- More --
fetching https://github.com/google/vim-maktaba
-- More --
fetching https://github.com/gregsexton/gitv
```
also the ^C won't stop the update script.
