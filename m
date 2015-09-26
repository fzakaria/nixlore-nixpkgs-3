From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [question] emacs+nix as self-contained?
Date: Sat, 26 Sep 2015 09:56:13 +0000
Message-ID: <10072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10072
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,
# Observation

Nix/NixOS and emacs are awesome.

But having an emacs' setup declarative and reproducible is not easy.
Many emacs package mode depends on OS tools (EDIT: be that binaries or libraries -> dependent on the environment).
# Goal

I'd like to leverage nix's awesomness to try and make an out of the box self-dependent emacs
(no external tools needed but nix).
# Why

I'd like to avoid what I tried to do at some point for example in haskell, to orchestrate cabal to install os tools I know the modes depend on:
- https://github.com/ardumont/haskell-pack/blob/master/haskell-pack.el#L13-L29
- https://github.com/ardumont/haskell-pack/blob/master/haskell-pack.el#L65-L70
  (it's still in my conf but I came to a point where i want to get rid of it)

Which supposedly i should also do for other envs as well (js with npm/grunt/bower...?, python with pip/easy_install...?, java with ant/ivy/maven/gradle...?, clojure with lein/boot?, haskell with cabal/stack...?, etc...)
This is a complex question since you could also install it using your main distribution's package (provided it's maintained as a package...)
# Where i'm at

I've read multiple documentations, people's setup, some nix code about this but I'm struggling with this:
- https://nixos.org/wiki/Development_Environments
- https://nixos.org/wiki/Emacs_configuration
- https://gist.github.com/DamienCassou/e1e6b3746789276b7b25
- https://github.com/NixOS/nixpkgs/blob/0761f81da71fc6a940c7f51129b6c7717db78e87/nixos/doc/manual/configuration/customizing-packages.xml
- lethalman's awesome blog http://lethalman.blogspot.it/ (i can't say i read all yet and sometimes, i don't quite get everything but it's on me)
- https://github.com/jwiegley/nix-config/blob/master/config.nix
- ...
# my sample

So far, here is what i've come up with (this is python oriented ftm...):
- I override emacs' derivation to provide an emacs wrapper with PYTHONPATH setuped...
- I build an emacs environment with emacs' package (using nix's emacs-packages.nix definitions and not directly melpa/marmalade/etc...)

(Ideally, I would have liked to make this in one buildEnv but failed)

Here is my actual `~/.nixpkgs/config.nix`:

``` txt
{ pkgs }:

{
  ...

  # source: https://nixos.org/wiki/Howto_develop_software_on_nixos
  packageOverrides = self : with pkgs;
    rec {
     ...

      emacs24 = self.emacs24.overrideDerivation (args: rec {
        # withGTK3 = true;
        # withGTK2 = false;
        buildInputs = (args.buildInputs ++ [
          makeWrapper
          python3
          python34Packages.elpy
          python27Packages.rope
          python34Packages.virtualenv
          python34Packages.jedi
          python34Packages.flake8
          python34Packages.autopep8
          python34Packages.importmagic
        ]);
        postInstall = with python34Packages; (args.postInstall + ''
          echo "This is PYTHONPATH: " $PYTHONPATH
          wrapProgram $out/bin/emacs \
              --prefix PYTHONPATH : "$(toPythonPath ${python3}):$(toPythonPath ${ipython}):$(toPythonPath ${pip}):$PYTHONPATH" \
              --prefix PYTHONPATH : "$(toPythonPath ${virtualenv})" \
              --prefix PYTHONPATH : "$(toPythonPath ${elpy})" \
              --prefix PYTHONPATH : "$(toPythonPath ${jedi})" \
              --prefix PYTHONPATH : "$(toPythonPath ${autopep8})" \
              --prefix PYTHONPATH : "$(toPythonPath ${flake8})" \
              --prefix PYTHONPATH : "$(toPythonPath ${python27Packages.rope})";
         '');
      });

      # emacs with modes
      emacsToolsEnv = pkgs.buildEnv {
        name = "emacsTools";
#        ignoreCollisions = true;
        paths = [
          (emacsWithPackages
            (with emacs24PackagesNg; [
              aspell
              aspellDicts.en
              aspellDicts.fr
              flycheck
              flycheck-pos-tip

              markdown-mode
              markdown-toc
              org-trello
              org2jekyll
              auto-complete
              ac-haskell-process
              company
              haskell-mode
              structured-haskell-mode
              ace-jump-mode
              exec-path-from-shell
              god-mode
              magit
              projectile
              switch-window
              smart-mode-line
              undo-tree
              use-package
              dash
              dash-functional
              s
              deferred
              diminish
              popup
              helm
              helm-swoop
              elpy

              emacs24Packages.cask
            ])
          )];
        };
   ...
   };
}

```

Once installed:

``` sh
# tony at corellia in ~ [11:48:34]
$ nix-env -q | grep -i emacsTools
emacsTools
```

The emacsToolsEnv generates a wrapper in ~/.nix-profile/bin/emacs with the right emacs-load-path so emacs can load those modes.

``` sh
# tony at corellia in ~/repo/perso/nixpkgs on git:python-packages-init-importmagic o [11:47:20]
$ cat ~/.nix-profile/bin/emacs
#! /nix/store/xag5ayq906w9zhlxs8wayv4kvpiyqphq-bash-4.3-p42/bin/bash -e
export EMACSLOADPATH=$EMACSLOADPATH${EMACSLOADPATH:+:}/nix/store/3m1kzririij18z7bfk5152warvmgwnp3-emacs-with-packages-24.5/share/emacs/site-lisp:
exec /nix/store/4wyj8piahnh3h6lbad5y26r4h49nxf8w-emacs-24.5/bin/emacs "${extraFlagsArray[@]}" "$@"
```

The emacs wrapped in this script points to a wrapper with the right pythonpath.
Then for example, elpy-mode, could now `supposedly` find the libraries it needs in the nix store
(supposedly because right now, some python libs are seen and some are not but off-topic)

``` sh
# tony at corellia in ~/repo/perso/nixpkgs on git:python-packages-init-importmagic o [11:47:07]
$ cat  /nix/store/4wyj8piahnh3h6lbad5y26r4h49nxf8w-emacs-24.5/bin/emacs
#! /nix/store/xag5ayq906w9zhlxs8wayv4kvpiyqphq-bash-4.3-p42/bin/bash -e
export PYTHONPATH=/nix/store/lwz7kmb4jzgh3da04p1pa723i6084xk0-python3-3.4.3/lib/python3.4/site-packages:/nix/store/5fm7f0hkcimg6ap7fp7jdkbi1lm3z791-python3.4-ipython-4.0.0/lib/python3.4/site-packages:/nix/store/9r1xwggaw4adlmfjpg9162zbn60nh8f7-python3.4-pip-1.5.6/lib/python3.4/site-packages:${PYTHONPATH:+:}$PYTHONPATH
export PYTHONPATH=/nix/store/fnhnyns9kxhgm1yfkkb30jzdmgzny20l-python3.4-virtualenv-1.11.6/lib/python3.4/site-packages${PYTHONPATH:+:}$PYTHONPATH
export PYTHONPATH=/nix/store/j3n2f94a4hwsxhd4s93yi2chj339m4nk-python3.4-elpy-1.0.1/lib/python3.4/site-packages${PYTHONPATH:+:}$PYTHONPATH
export PYTHONPATH=/nix/store/6fc2l6w2f5mdkx643dywfwaksimxlg5n-python3.4-jedi-0.8.1/lib/python3.4/site-packages${PYTHONPATH:+:}$PYTHONPATH
export PYTHONPATH=/nix/store/vf34lphfs0nys91x697s340v5kxrjbxj-python3.4-autopep8-1.0.4/lib/python3.4/site-packages${PYTHONPATH:+:}$PYTHONPATH
export PYTHONPATH=/nix/store/5an676q53gs3874rcb9jr9qb22nmbkiq-python3.4-flake8-2.3.0/lib/python3.4/site-packages${PYTHONPATH:+:}$PYTHONPATH
export PYTHONPATH=/nix/store/gz820vp89bajnxnfkwv7ndzcqp0zng0k-python2.7-rope-0.10.2/lib/python3.4/site-packages${PYTHONPATH:+:}$PYTHONPATH
exec -a "$0" /nix/store/4wyj8piahnh3h6lbad5y26r4h49nxf8w-emacs-24.5/bin/.emacs-wrapped "${extraFlagsArray[@]}" "$@"
```

Is this the right way to go?
Is there a simpler way?
If not, can you please help me finding the way?

_might-be worth notes_:
- I use emacsclient
- I switch to multiple machines not necessarily with the same OS (currently debian and nixos), nix is the common denominator though (or I tend to anyway)

Anything (links to doc, code, or config, etc...) is welcome :D

Thanks for your time.

Cheers,

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10072
