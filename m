From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PYTHONPATH handling in neovim breaks YouCompleteMe
Date: Sun, 03 May 2020 21:31:41 +0000
Message-ID: <64048.c623185626@nixpkgs.nixlore.dev>
In-Reply-To: <64048@nixpkgs.nixlore.dev>
References: <64048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64048#issuecomment-623185626
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in case it helps anyone, my current workaround is:

```nix
{ nixpkgs, python }:  # the python passed here is 'python38Full'

with nixpkgs;
with vimPlugins;

nixpkgs.neovim.override {

  vimAlias = true;

  configure = {
    packages.YouCompleteMe.start = [ YouCompleteMe ];  # autocompletion
    # ... other packages elided for clarity ...

    customRC = (nixpkgs.lib.concatStringsSep "\n"
      [ (builtins.readFile ./vimrc)
        ''
        let g:ycm_python_binary_path = '${python}/bin/python'
        ''
      ]
    );
  };
}
```
