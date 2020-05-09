From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gccemacs packaging
Date: Sat, 09 May 2020 18:22:49 +0000
Message-ID: <87400.c626216503@nixpkgs.nixlore.dev>
In-Reply-To: <87400@nixpkgs.nixlore.dev>
References: <87400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87400#issuecomment-626216503
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For gccemacs, I have this at the end of emacs/wrapper.nix:

```
  for dir in $out/share/emacs/site-lisp/elpa/*; do
    rm -f $dir/*.elc
    pushd $dir
    emacs --batch --quick \
          --eval \
          "(let ((default-directory \"$out/share/emacs/site-lisp\"))
          (normal-top-level-add-subdirs-to-load-path))" \
          -L . -f batch-native-compile $(printf '%s\n' $dir/*.el | grep -v \\\(-autoloads\\.el$\\\|-pkg\\.el$\\\)) || true
    popd
  done
```

This compiles native versions of all of the packages in elpa. In the future, we'd probably want to do `batch-native-compile` for every Emacs package.

It takes a long time to compile but it looks like it works okay. The only issue with gccemacs I've found is that startup is really really slow even without comp-deferred-compilation. Previously it takes like ~1s to start Emacs, with gccemacs it's now like ~4s.
