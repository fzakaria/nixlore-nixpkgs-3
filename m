From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document embedding Emacs configuration inside of an emacsWithPackages
Date: Thu, 23 Mar 2017 12:47:59 +0000
Message-ID: <24243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24243
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I spent a long time trying to figure out how to make an `emacsWithPackages` that contained my personal configuration. I wanted to avoid having an ~/.emacs.d/init.el`. I don't know where else to put this sort of knowledge, and it may not be idiomatic emacs, but I think it is worth documenting:
```nix
{ pkgs ? import <nixpkgs> {} }:
let
  stdenv = pkgs.stdenv;

  emacsEcosystem = pkgs.emacsPackagesNg;
  trivialBuild = pkgs.callPackage <nixpkgs/pkgs/build-support/emacs/trivial.nix> {
    emacs = pkgs.emacs;
  };

  my-mode = emacsEcosystem.trivialBuild {
    pname = "my-mode";
    version = "1970-01-01";
    src = pkgs.writeText "default.el" ''
      ;; You can put global config here, especially things that don't
      ;; symbols from plugins to be defined
      (global-set-key (kbd "<end>") 'end-of-line)
      (global-set-key (kbd "<home>") 'beginning-of-line)
      (add-hook 'before-save-hook 'delete-trailing-whitespace)
      (setq graphviz-dot-dot-program "${pkgs.graphviz}/bin/dot")
      (setq graphviz-dot-view-edit-command nil)


      (defun my-moode-delayed-load ()
            (editorconfig-mode 1)
      )
      (add-hook 'after-init-hook #'my-mode-delayed-load)
    '';
  };
in
(emacsEcosystem.emacsWithPackages (epkgs: with epkgs.melpaPackages; [
  editorconfig
  graphviz-dot-mode
] ++ [my-mode]))
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24243
