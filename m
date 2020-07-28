From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapNeovim: consolidate makeWrapper arguments and more
Date: Tue, 28 Jul 2020 01:53:24 +0000
Message-ID: <88110.c664729514@nixpkgs.nixlore.dev>
In-Reply-To: <88110@nixpkgs.nixlore.dev>
References: <88110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88110#issuecomment-664729514
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw I'm testing this by `nix-build`ing this file in the nixpkgs tree:
```nix
with import ./. {};
neovim.override {
  vimAlias = true;
  configure = {
    packages.myPlugins = with pkgs.vimPlugins; {
      start = [ vim-lastplace vim-nix ];
      opt = [];
    };
    customRC = ''
      " your custom vimrc
      set nocompatible
      set backspace=indent,eol,start
      " ...
    '';
  };
}
```

I think the cleanups are nice, and I also wouldn't mind seeing the double-wrapping being prevented. But even just the `symlinkJoin` would be nice to have.
