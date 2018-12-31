From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable broken by missing `pname` attribute in vim-plugins
Date: Mon, 31 Dec 2018 12:27:49 +0000
Message-ID: <53112.c450640478@nixpkgs.nixlore.dev>
In-Reply-To: <53112@nixpkgs.nixlore.dev>
References: <53112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53112#issuecomment-450640478
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The expression:

  vim.nix (click to expand)
```text
pkgs:
let
  cfg = {
    vimrcConfig.vam.knownPlugins =
      pkgs.vimPlugins // ({
        "vim-trailing-whitespace" = pkgs.vimUtils.buildVimPluginFrom2Nix rec {
          name = "vim-trailing-whitespace";
          src = pkgs.fetchFromGitHub {
            owner = "bronson";
            repo = "vim-trailing-whitespace";
            rev = "4c596548216b7c19971f8fc94e38ef1a2b55fee6";
            sha256 = "0f1cpnp1nxb4i5hgymjn2yn3k1jwkqmlgw1g02sq270lavp2dzs9";
          };
          dependencies = [];
        };
      });
    vimrcConfig.vam.pluginDictionaries =
      [ { names = [ "vim-trailing-whitespace"
                  ];
        } ];
    name = "vim";
  };
in
  pkgs.lib.overrideDerivation (pkgs.vim_configurable.customize cfg) (o: { })
```
Then use nix repl to build it:
```
nix-repl> pkgs = import <nixpkgs> {}

nix-repl> :b import ./vim.nix pkgs
error: attribute 'pname' missing, at /nix/store/0xxqwhx8bllq2cyns1c1pqnpkwgwpp74-nixos-19.03pre164715.201d739b0ff/nixos/pkgs/misc/vim-plugins/vim-utils.nix:258:41
```
Thanks!
