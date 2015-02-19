From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellMode ghci-ng: <command line>: cannot satisfy -package-id
Date: Thu, 19 Feb 2015 23:35:54 +0000
Message-ID: <6466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6466
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm trying to use ghci-ng (compiled from chrisdone's github repo in a ghcWithPackages environment) with haskell-mode in emacs. To be sure that the error doesn't reside in my particular config, I'm trying also the one suggested by @chrisdone at https://github.com/chrisdone/emacs-haskell-config.

So, either way, when I try to start a repl, using cabal-repl as the value for haskell-process-type, I get the error in http://lpaste.net/120787

Note that in the specific case it was complaining about the package foldl, but it always complains about a valid installed library (even base).

Also, when I load a library in simple ghci-ng (command line, not emacs), I get errors like:

```
SubTranslate.hs:5:8:
    Could not find module ‘Data.Text’
    Perhaps you meant Data.Set (from containers-0.5.5.1)
    Use -v to see a list of the files searched for.
```

It seems that it can't see the other packages, but why should that be the case?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6466
