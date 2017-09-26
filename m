From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package 'yi' is broken
Date: Tue, 26 Sep 2017 02:26:01 +0000
Message-ID: <28248.c332067599@nixpkgs.nixlore.dev>
In-Reply-To: <28248@nixpkgs.nixlore.dev>
References: <28248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28248#issuecomment-332067599
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can go in various places, but the easiest is to add this to ~/.config/nixpkgs/config.nix:

```nix
{
  packageOverrides = pkgs: {
    haskellPackages = pkgs.haskellPackages.override {
      overrides = self: super: {
        yi-core            = super.yi-core_0_14_0;
        yi-frontend-vty    = super.yi-frontend-vty_0_14_0;
        yi-fuzzy-open      = super.yi-fuzzy-open_0_14_0;
        yi-ireader         = super.yi-ireader_0_14_0;
        yi-keymap-cua      = super.yi-keymap-cua_0_14_0;
        yi-keymap-emacs    = super.yi-keymap-emacs_0_14_0;
        yi-keymap-vim      = super.yi-keymap-vim_0_14_0;
        yi-language        = super.yi-language_0_14_0;
        yi-misc-modes      = super.yi-misc-modes_0_14_0;
        yi-mode-haskell    = super.yi-mode-haskell_0_14_0;
        yi-mode-javascript = super.yi-mode-javascript_0_14_0;
        yi-snippet         = super.yi-snippet_0_14_0;
      };
    };
  };
}
```
