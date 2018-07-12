From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix neovim PYTHONPATH handling
Date: Thu, 12 Jul 2018 20:53:12 +0000
Message-ID: <43388.c404647037@nixpkgs.nixlore.dev>
In-Reply-To: <43388@nixpkgs.nixlore.dev>
References: <43388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43388#issuecomment-404647037
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a commit making ensime-vim.pythonDependencies a function as well.
This was tested with this vim config:
```nix
let
  pkgs = import ./default.nix {};
  config = {
    packages.myVimPackage = with pkgs.vimPlugins; {
      start = [ ensime-vim ];
    };
  };
  neovim = pkgs.neovim.override {
    configure = config;
  };
in
  neovim
```

Note that this didn't work before, python dependencies were only taken into account for vam and pathogen plugins.
besides, it seems ensime switched to python3.
