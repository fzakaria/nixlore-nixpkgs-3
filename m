From: "romatthe" <romatthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building emacs-packages-deps fails: subdirs.el is missing
Date: Fri, 16 Aug 2019 03:11:11 +0000
Message-ID: <66706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66706
X-GitHub-Login: romatthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm trying to build an Emacs configuration using `emacsWithPackages` and `emacsPackagesNgGen`. In doing so I am using the following configuration (using home-manager):

```nix
{ pkgs, ... }:

let
  emacsGtk = (pkgs.emacs.override {
    withGTK3 = true;
    withGTK2 = false;
  });
  emacsPackages = (pkgs.emacsPackagesNgGen emacsGtk).overrideScope (self: super: {
    all-the-icons        = self.melpaPackages.all-the-icons;
    doom-modeline        = self.melpaPackages.doom-modeline;
    doom-themes          = self.melpaPackages.doom-themes;
    exec-path-from-shell = self.melpaPackages.exec-path-from-shell;
    helpful              = self.melpaPackages.helpful;
    hide-mode-line       = self.melpaPackages.hide-mode-line;
    use-package          = self.melpaPackages.use-package;
  });
  emacsP = emacsPackages.emacsWithPackages (epkgs: with epkgs; [
    all-the-icons
    doom-modeline
    doom-themes
    exec-path-from-shell
    helpful
    hide-mode-line
    use-package
  ]);
in
{
  home.packages = with pkgs; [
    emacs-all-the-icons-fonts 
  ];

  programs.emacs = {
    enable = true;
    package = emacsP;
  };

  home.file.".emacs.d/init.el".source              = ./emacs/init.el;
  home.file.".emacs.d/lisp/init-sysinfo.el".source = ./emacs/lisp/init-sysinfo.el;
  home.file.".emacs.d/lisp/init-package.el".source = ./emacs/lisp/init-package.el;
  home.file.".emacs.d/lisp/init-basic.el".source   = ./emacs/lisp/init-basic.el;
  home.file.".emacs.d/lisp/init-ui.el".source      = ./emacs/lisp/init-ui.el;
}
```
Building my configuration results in the following (I'm using home-manager):
```shell
$ home-manager build
trace: WARNING: `overrideScope` (from `lib.makeScope`) is deprecated. Do `overrideScope' (self: super: { … })` instead of `overrideScope (super: self: { … })`. All other overrides have the parameters in that order, including other definitions of `overrideScope`. This was the only definition violating the pattern.
these derivations will be built:
  /nix/store/6nnyf7rvwzbb98ancm698yzicp04hz8v-emacs-packages-deps.drv
  /nix/store/0lkvcnlmskia523gbb0cn74n0cz22fx2-emacs-with-packages-with-packages-26.1.drv
  /nix/store/5jjpj9iyam7mcx7phc448nl9mhx32hab-home-manager-path.drv
  /nix/store/5wdxjg6qhwbzgqb0gygl9skgb4mq5r8n-hm_fontconfigconf.d10hmfonts.conf.drv
  /nix/store/pc5wn11j8lf0gj4s8lp6acgsysk928lf-activation-script.drv
  /nix/store/xnnys27y3cc888ld76sri89ll2550700-home-manager-files.drv
  /nix/store/zj308d2zl05axhw2rpgnq3sx5iyhywlp-home-manager-generation.drv
building '/nix/store/6nnyf7rvwzbb98ancm698yzicp04hz8v-emacs-packages-deps.drv'...
Loading /nix/store/ccd0cnxkiqgshd2ic5x2wsrz4wn6inak-emacs-26.1/share/emacs/site-lisp/site-start.el (source)...
>>Error occurred processing /nix/store/p9pl2zyxvzfshdiaa4bs80kw31s1xidz-emacs-packages-deps/share/emacs/site-lisp/subdirs.el: File is missing (("Opening input file" "No such file or directory" "/nix/store/p9pl2zyxvzfshdiaa4bs80kw31s1xidz-emacs-packages-deps/share/emacs/site-lisp/subdirs.el"))
builder for '/nix/store/6nnyf7rvwzbb98ancm698yzicp04hz8v-emacs-packages-deps.drv' failed with exit code 1
cannot build derivation '/nix/store/0lkvcnlmskia523gbb0cn74n0cz22fx2-emacs-with-packages-with-packages-26.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5jjpj9iyam7mcx7phc448nl9mhx32hab-home-manager-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zj308d2zl05axhw2rpgnq3sx5iyhywlp-home-manager-generation.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zj308d2zl05axhw2rpgnq3sx5iyhywlp-home-manager-generation.drv' failed

```

**To Reproduce**
Include my configuration and rebuild the system

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.66, NixOS, 19.03.173298.1f22d5b6f87 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173298.1f22d5b6f87"`
 - channels(romatthe): `"home-manager, nixos-19.09pre188690.8746c77a383"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66706
