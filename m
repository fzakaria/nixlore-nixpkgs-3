From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: add standalone module to configure it
Date: Fri, 01 Mar 2019 12:34:54 +0000
Message-ID: <55635.c468650845@nixpkgs.nixlore.dev>
In-Reply-To: <55635@nixpkgs.nixlore.dev>
References: <55635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55635#issuecomment-468650845
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't looked at the implementation, but I don't really agree with the premise. Sorry if this sounds overly negative. That said I'm not trying to criticise you (you're doing good work) or block this from being merged, just giving my opinion.

NixOS modules have some advantages, but also significant disadvantages:
- harder to override
- harder to cherry-pick from a different release
- impossible to have multiple versions installed
- has to be re-implemented for user-level (like `home-manager`)

How does this enable you to have a custom `nvimrc` for each nix-shell? I'd argue its the other way around. You can have a custom nvim for each nix-shell right now, but I don't know how you would do that with a nixos module. It may simplify one use case (single neovim installation on nixos), but only adds to the confusion for all other use cases. In my humble opinion, nixos module should only be used for services and system configuration.

Also I think a lot of the complexity with the current way to configure neovim comes from `vam` and having multiple backends in general (https://github.com/NixOS/nixpkgs/issues/56338). If we only had native packages, it would significantly simplify the manual section and configuration is as easy as:

```nix
environment.systemPackages = with pkgs; [
  (neovim.override {
    configure = {
      packages.pkg = with vimPlugins; {
        start = [
          gruvbox
          base16-vim
        ];
        opt = [
          vim-nix
        ];
      };
      customRC = ''
        " something
      '';
    };
  })
]
```

I don't think that is particularly hard. Just unfortunately unstandardized and badly documented.

Regarding the other aspects of this PR:

> Using `-u` to load the generated config breaks vim expectations about setting $MYVIMRC,
> detecting and autoloading .nvimrc / .vimrc.
> This PR changes the behavior (not backwards compatible) to fix this.

That would be nice to fix, but `source` doesn't set `MYVIMRC` either, does it? We could just set the `MYVIMRC` env var directly.

> The configuration is not fully declarative anymore as it will also attempt to load the user configuration.

I think that is a net negative. At least as a default. It goes against the point of configuring it through nix.

> It adds a knob to disable generation of the neovim remote plugin manisfest.

There shouldn't be any reason to do this. If there is, that is a bug that should be fixed. I'd be careful adding a config option to work around a bug. If it is broken right now, I'd rather have it disabled entirely until it is fixed.
