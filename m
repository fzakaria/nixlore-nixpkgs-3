From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cedille: init at v1.0.0
Date: Sat, 13 Oct 2018 17:07:54 +0000
Message-ID: <48288.c429558474@nixpkgs.nixlore.dev>
In-Reply-To: <48288@nixpkgs.nixlore.dev>
References: <48288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48288#issuecomment-429558474
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I packaged the elisp now as well.

Here's an example of how to set up emacs to use this modes.

https://gist.github.com/0971d372954137c4578ae9c06d31414c
```
let
  np = import <nixpkgs> {};
  myEmacsConfig = np.writeText "default.el" ''
;; initialize package
(require 'package)
(package-initialize 'noactivate)
;; load some packages
(setq cedille-path "${np.cedille}/bin")
(require 'cedille-mode)
    '';
    myEmacs = np.emacsWithPackages (epkgs: (with epkgs; [
      (np.runCommand "default.el" {} ''
mkdir -p $out/share/emacs/site-lisp
cp ${myEmacsConfig} $out/share/emacs/site-lisp/default.el
'')
      np.emacsPackages.cedille
      melpaStablePackages.use-package
    ]));
in
  np.mkShell { buildInputs = [ myEmacs ];}
```
