From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Decide on a single vim plugin infrastructure
Date: Mon, 25 Feb 2019 11:05:19 +0000
Message-ID: <56338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56338
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When managing vim plugins through nix, we currently support multiple "backends":

- vim's native "packages" (which is relatively new and hasn't been around when the nix vim infrastructure was created)
- @MarcWeber's [VAM](https://github.com/MarcWeber/vim-addon-manager), which I think was partly created with nix in mind
- [vim-plug](https://github.com/junegunn/vim-plug) which is one of the most popular plugin managers
- [pathogen](https://github.com/tpope/vim-pathogen) which is also very popular, but much more simple (more on the vim-packages level)

As previously discussed in https://github.com/NixOS/nixpkgs/pull/52685#issuecomment-466338960, it is not clear what the advantage of multiple backends is. Since nix does most of the heavy lifting  Nix does most of the heavy lifting:

- managing dependencies
- generating a vimrc snippet to load them
- keeping them up to date
- generating documentation and remote plugin manifests

The backend is only really needed to manage the "runtimepath" (i.e. actually load the plugins). The native "packages" implementation seems like a perfect fit for that.

Maintaining multiple backends makes development much harder. It takes a while to understand `vim-utils.nix`. It is not trivial to test changes on all provided backends. Examples for issues caused by the fragmentation (most by me):

- https://github.com/NixOS/nixpkgs/pull/52767
- https://github.com/NixOS/nixpkgs/issues/54585
- https://github.com/NixOS/nixpkgs/issues/53112
- https://github.com/NixOS/nixpkgs/pull/52685#issuecomment-465221226

I have the impression that most people use either VAM or vim-packages. Because it is the "official" package manager and minimal, I think it makes sense to focus on vim-packages.
If we decide to drop other backends, end-users will have to migrate. That is not hard, but involves manual work. It is unclear if the trade-off "nixpkgs development" and "one-time user action needed" is worth it. That is what this issue is about.

## Configuration examples:

VAM:

```nix
neovim.override {
  configure.vam = {
    vimrcConfig.vam.knownPlugins = pkgs.vimPlugins; # optional
    vimrcConfig.vam.pluginDictionaries = [
      # load always
      { name = "youcompleteme"; }
      { names = ["youcompleteme" "foo"]; }

      # only load when opening a .php file
      { name = "phpCompletion"; ft_regex = "^php\$"; }
      { name = "phpCompletion"; filename_regex = "^.php\$"; }

      # provide plugin which can be loaded manually:
      { name = "phpCompletion"; tag = "lazy"; }
    ];
  };
}
```

vim-packages

```nix
neovim.override {
  configure.packages.myVimPackage = with pkgs.vimPlugins; {
    # loaded on launch
    start = [ youcompleteme fugitive ];
    # manually loadable by calling `:packadd $plugin-name` (or by autocommand)
    opt = [ phpCompletion elm-vim ];
  };
}
```

CC @Mic92 @Ma27 @MarcWeber @rvolosatovs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56338
