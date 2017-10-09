From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages uses dependencies from wrong package set
Date: Mon, 09 Oct 2017 09:29:34 +0000
Message-ID: <27083.c335106963@nixpkgs.nixlore.dev>
In-Reply-To: <27083@nixpkgs.nixlore.dev>
References: <27083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27083#issuecomment-335106963
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the help everyone! 

I settled on overriding specific packages and their dependencies, then I picked all packages from `epkgs` instead of a mix of specific package set (such as `epkgs.melpaPackages`). `overrideScope` was not available to me (I guess that it's something that was introduced after the 17.03 release), but `override` worked fine. 

Here's what my full package selection looks like, in case someone else stumbles upon this thread and use NixOS 17.03:

```elisp
  emacsPackages = (emacsPackagesNgGen emacs).override (super: self: {
    counsel            = self.melpaPackages.counsel;
    counsel-projectile = self.melpaPackages.counsel-projectile;
    google-c-style     = self.melpaPackages.google-c-style;
    hamlet-mode        = self.melpaPackages.hamlet-mode;
    ivy                = self.melpaPackages.ivy;
    ob-php             = self.melpaPackages.ob-php;
    ob-restclient      = self.melpaPackages.ob-restclient;
    php-mode           = self.melpaPackages.php-mode;
    projectile         = self.melpaPackages.projectile;
    restclient         = self.melpaPackages.restclient;
    swiper             = self.melpaPackages.swiper;
    undo-tree          = self.melpaPackages.undo-tree;
  });
  emacsP = emacsPackages.emacsWithPackages (epkgs: with epkgs; [
    ace-jump-mode
    counsel
    counsel-projectile
    diminish
    dockerfile-mode
    editorconfig
    elm-mode
    engine-mode
    ess
    evil
    evil-magit
    feature-mode
    go-mode
    google-c-style
    gotham-theme
    guide-key
    hamlet-mode
    haskell-mode
    htmlize
    lua-mode
    magit
    markdown-mode
    neotree
    nix-mode
    ob-php
    ob-restclient
    php-mode
    powerline
    projectile
    request
    restclient
    sass-mode
    terraform-mode
    undo-tree
    use-package
    web-mode
    xterm-color
    yaml-mode
    yasnippet
  ]);
```
