From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing generated Emacs packages
Date: Sun, 13 Nov 2016 13:37:35 +0000
Message-ID: <18934.c260186662@nixpkgs.nixlore.dev>
In-Reply-To: <18934@nixpkgs.nixlore.dev>
References: <18934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18934#issuecomment-260186662
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have changes that move a number of emacsPackages.\* to be references to emacsPackageNg.*.  Generally of the form:
-    haskellMode = callPackage ../applications/editors/emacs-modes/haskell { };
-    haskellMode = emacsPackagesNg.haskell-mode;

(and remove the corresponding file) hand-maintained expression.

I have been reluctant to push them upstream because I am uncertain how to be sure they don't break anything.  I'm interested in suggestions, even if they're somewhat manual (instantiate a shell with just that emacs package installed, verify it is available, turn on the major mode or evaluate a likely function, for instance).

I'm happy to do the legwork of implementation, but I don't feel qualified to lead figuring out what the right process should be, so I would appreciate any suggestions.
