From: "akirak" <akirak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs infrastructure tracking issue
Date: Mon, 01 Jun 2020 15:04:21 +0000
Message-ID: <66303.c636910741@nixpkgs.nixlore.dev>
In-Reply-To: <66303@nixpkgs.nixlore.dev>
References: <66303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66303#issuecomment-636910741
X-GitHub-Login: akirak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I am currently developing [a Nix-based framework](https://github.com/akirak/melpa-check) for testing Emacs packages, which uses Steve Purcell's [nix-emacs-ci](https://github.com/purcell/nix-emacs-ci) for backported previous versions of Emacs. It also uses [emacs-overlay](https://github.com/nix-community/emacs-overlay) for a fresh set of packages required by a package under test.

In some situations, however, [it fails to run tests](https://github.com/akirak/melpa-check/issues/6) on older versions of Emacs, and this seems to be about built-in packages of Emacs. For example, `lsp-dart` fails on Emacs 25.2 with the following error due to missing `define-symbol-prop` function:

> Debugger entered--Lisp error: (void-function define-symbol-prop)
  define-symbol-prop(lsp-range--pcase-macroexpander edebug-form-spec nil)
  byte-code("\300\301\302\303#\300\304\305\301#\303\207" [define-symbol-prop lsp-range--pcase-macroexpander edebug-form-spec nil lsp-range pcase-macroexpander] 5)
  require(lsp-mode)
  eval-buffer(#<buffer  *load*-31078> nil "/run/user/1000/lsp-dart-ert5uy/lsp-dart-utils.el" nil t)  ; Reading at buffer position 822
  load-with-code-conversion("/run/user/1000/lsp-dart-ert5uy/lsp-dart-utils.el" "/run/user/1000/lsp-dart-ert5uy/lsp-dart-utils.el" nil t)
  require(lsp-dart-utils)
  eval-buffer(#<buffer  *load*> nil "/run/user/1000/lsp-dart-ert5uy/test/lsp-dart-utils-test.el" nil t)  ; Reading at buffer position 784

`lsp-mode` uses `pcase-defmacro` macro, which had already existed in Emacs 25.2 but changed to call `define-symbol-prop` function in Emacs 26,  [which had not existed before](https://github.com/emacs-mirror/emacs/commit/bfb8d33fd18b1d9fd5868204d472cb19f5bcafbe). I suppose Emacs packages in the Nix repo are built with builtin packages contained in the latest version of Emacs (26.3 at present), which can cause issues in old versions of Emacs. Is this view correct?

What would be a proper solution to run latest packages on older versions of Emacs? Is it necessary to override every package depending on such built-in packages, as suggested in https://github.com/NixOS/nixpkgs/issues/66303#issuecomment-520575515? Or should I even create a different variant of package set for each version of Emacs? Would wrapping macro expansions with `eval-and-compile` or something would prevent the missing function error? Thank you in advance.
