From: "thomastjeffery" <thomastjeffery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package 'yi' is broken
Date: Tue, 26 Sep 2017 03:00:20 +0000
Message-ID: <28248.c332072405@nixpkgs.nixlore.dev>
In-Reply-To: <28248@nixpkgs.nixlore.dev>
References: <28248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28248#issuecomment-332072405
X-GitHub-Login: thomastjeffery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the help!

I probably should have mentioned, I'm using NixOS 17.09.

The package dependent on `yi-rope` is `yi-core-0.15.0`.

Specifically, version `0.15.0` is *incompatible* with `yi-rope >=0.9`.

I tried again using the `master` channel instead of `17.09`, and had the overrides point to `package_16_0`, and added the override `yi-rope-0_10`.

my `~/.config/nixpkgs/config.nix` now looks like:

```nix
{
  packageOverrides = pkgs: {
    haskellPackages = pkgs.haskellPackages.override {
      overrides = self: super: {
        yi-core            = super.yi-core_0_16_0;
        yi-frontend-vty    = super.yi-frontend-vty_0_16_0;
        yi-fuzzy-open      = super.yi-fuzzy-open_0_16_0;
        yi-ireader         = super.yi-ireader_0_16_0;
        yi-keymap-cua      = super.yi-keymap-cua_0_16_0;
        yi-keymap-emacs    = super.yi-keymap-emacs_0_16_0;
        yi-keymap-vim      = super.yi-keymap-vim_0_16_0;
        yi-language        = super.yi-language_0_16_0;
        yi-misc-modes      = super.yi-misc-modes_0_16_0;
        yi-mode-haskell    = super.yi-mode-haskell_0_16_0;
        yi-mode-javascript = super.yi-mode-javascript_0_16_0;
        yi-snippet         = super.yi-snippet_0_16_0;
        yi-rope            = super.yi-rope_0_10;
      };
    };
  };
}
```

I'll let you know if this build works.

I still think it's ridiculous that we even have version numbers in package names in the first place. It's a messy and confusing workaround.
