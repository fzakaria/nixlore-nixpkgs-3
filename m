From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimUtils.vimrcFile: fixes packpath order
Date: Thu, 20 Feb 2020 15:45:32 +0000
Message-ID: <78385.c589146234@nixpkgs.nixlore.dev>
In-Reply-To: <78385@nixpkgs.nixlore.dev>
References: <78385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78385#issuecomment-589146234
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested this with a simple config :
```
neovim.override {
    configure = {
      customRC = ''
        set shiftwidth=2
        set softtabstop=2
        set expandtab
      '';
      packages.myVimPackage = with vimPlugins; {
        start = [
          coc-nvim
        ];
        opt = [ ];
      };
    };
  };
```

and `coc-nvim` is loading correctly.
@rvolosatovs Maybe you some custom config in your `~/.config/nvim` that is depending on the old broken behavior ?
