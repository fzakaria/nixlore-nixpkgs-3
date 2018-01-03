From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugin "LanguageClient-neovim" seems to miss dependencies
Date: Wed, 03 Jan 2018 19:56:25 +0000
Message-ID: <33391.c355110454@nixpkgs.nixlore.dev>
In-Reply-To: <33391@nixpkgs.nixlore.dev>
References: <33391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33391#issuecomment-355110454
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. I tried adding the missing packages to my `knownPlugins`:

```nix
  "vim-hug-neovim-rpc" = buildVimPlugin {
    name = "vim-hug-neovim-rpc";
    src = fetchgit {
      url = "https://github.com/roxma/vim-hug-neovim-rpc";
      rev = "60093847f0ba0a57ace54df30bd17a8239a99d6f";
      sha256 = "0rim73si32z1h9rh0i2qs5gy010cpb6mz1zxr197agf85zdq7x0f";
    };
    dependencies = [];
    pythonDependencies = with pkgs.python3Packages; [ neovim ];
  };

  "nvim-yarp" = buildVimPlugin {
    name = "nvim-yarp";
    src = fetchgit {
      url = "https://github.com/roxma/nvim-yarp";
      rev = "b222af8dbbfb35c6d833fd76a940f6ca2fe322fa";
      sha256 = "0rialn5xmyd3n02j81cflvljrx2lld2mhggni66frrjdz5c45xkl";
    };
    dependencies = [];
    pythonDependencies = with pkgs.python3Packages; [ neovim ];
  };
```

and import them into my 

```nix
pluginDictionaries = [
  /* others */
  { name = "LanguageClient-neovim"; }
  { name = "nvim-yarp"; }
  { name = "vim-hug-neovim-rpc"; }
];
```

But when firing up `vim` I still get

```
[vim-hug-neovim-rpc] Vim(pythonx):Traceback (most recent call last):
Error detected while processing function HandleCursorMoved[1]..yarp#core#notify[1]..yarp#core#wait_channel[5]..yarp#core#jobstart[2]..yarp#pyx#init[13]..yarp#core#serveraddr[1]..neovim_rpc#serveraddr:
line   15:
E605: Exception not caught: [vim-hug-neovim-rpc] requires `:pythonx import neovim` command to work
```
