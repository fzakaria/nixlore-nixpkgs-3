From: "doyougnu" <doyougnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Depending on a lisp package in lispPackages doesn't make the package's asd files available to ASDF
Date: Fri, 17 Sep 2021 05:09:30 +0000
Message-ID: <35306.c921496363@nixpkgs.nixlore.dev>
In-Reply-To: <35306@nixpkgs.nixlore.dev>
References: <35306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35306#issuecomment-921496363
X-GitHub-Login: doyougnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI for anyone who comes after. I got SLIME to work through nix-shell in a thoroughly hacky way:

1. you need the [nix-sandbox](https://github.com/travisbhartwell/nix-emacs) package
2. Then you need to set `inferior-lisp-program` in a `.dir-locals.el` in your project root or wherever you want:
```emacslisp
((lisp-mode . ((eval . (progn
                         (setq-local
                         inferior-lisp-program (concat
                                                "nix-shell "
                                                (nix-find-sandbox ".")
                                                " --run 'sbcl'"
                                                )))))))
```
`(nix-find-sanbox ".")` looks for `shell.nix` or `default.nix` then the rest is just constructing `nix-shell --run 'sbcl'`. Note that this doesn't actually use the sandboxes from `nix-sandbox`. You'll know you've succeeded when slime loads and you see:
```
This is SBCL 2.1.2.nixos, an implementation of ANSI Common Lisp.
More information about SBCL is available at <http://www.sbcl.org/>.

SBCL is free software, provided as is, with absolutely no warranty.
It is mostly in the public domain; some portions are provided under
BSD-style licenses.  See the CREDITS and COPYING files in the
distribution for more information.
```
If you have the [this](https://github.com/NixOS/nixpkgs/issues/35306#issuecomment-512162977) in your `.sbclrc` then you should be able to load slime and do:
```common-lisp
; SLIME 2.26.1
CL-USER> (ql:quickload '("hunchentoot"))
To load "hunchentoot":
  Load 1 ASDF system:
    hunchentoot
; Loading "hunchentoot"
.
("hunchentoot")
```
and see that `libssl` successfully loaded. Note that I have `openssl.dev` installed via home-manager, but `hunchentoot` is installed via the `shell.nix`:
```nixos
;; shell.nix
let
  description = "A very basic flake";
  pkgs = import <nixpkgs> { system = "x86_64-linux"; };
  in
  with pkgs;
  mkShell {
      buildInputs = [sbcl lispPackages.hunchentoot];
    }
```
Any suggestions for a better way appreciated.
