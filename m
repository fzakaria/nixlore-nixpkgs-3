From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: 0.17.5 -> 0.18.0
Date: Wed, 10 Jul 2019 20:30:52 +0000
Message-ID: <64590.r260339258@nixpkgs.nixlore.dev>
In-Reply-To: <64590@nixpkgs.nixlore.dev>
References: <64590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64590#pullrequestreview-260339258
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review pr 64590` passes on NixOS
diff LGTM
binaries work

however, the vim plugin is now part of the base fzf package, this looks to be desired from the diff and the previous version was just skipping it.

  Tree diffs
```
[nix-shell:~/.cache/nix-review/pr-64590-1]$ tree results/fzf/
results/fzf/
├── bin
│   ├── fzf
│   ├── fzf-share
│   └── fzf-tmux
└── share
    ├── fish
    │   ├── vendor_conf.d
    │   │   └── load-fzf-key-bindings.fish
    │   └── vendor_functions.d
    │       └── fzf_key_bindings.fish
    ├── fzf
    │   ├── completion.bash
    │   ├── completion.zsh
    │   ├── key-bindings.bash
    │   ├── key-bindings.fish
    │   └── key-bindings.zsh
    └── vim-plugins
        └── fzf-0.18.0
            └── plugin
                └── fzf.vim
```
```
[13:23:20] jon@jon-workstation ~/projects/nixpkgs (master)
$ tree /nix/store/pwrpkfhv2xkrp3f9viffz3j44ajr71i3-fzf-0.17.5-bin
/nix/store/pwrpkfhv2xkrp3f9viffz3j44ajr71i3-fzf-0.17.5-bin
├── bin
│   ├── fzf
│   ├── fzf-share
│   └── fzf-tmux
└── share
    ├── fish
    │   ├── vendor_conf.d
    │   │   └── load-fzf-key-bindings.fish
    │   └── vendor_functions.d
    │       └── fzf_key_bindings.fish
    └── fzf
        ├── completion.bash
        ├── completion.zsh
        ├── key-bindings.bash
        ├── key-bindings.fish
        └── key-bindings.zsh

6 directories, 10 files
```
```
https://github.com/NixOS/nixpkgs/pull/64590
3 package were build:
fzf vimPlugins.fzfWrapper xmloscopy
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
