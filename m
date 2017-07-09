From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: can not use imperatively installed packages as libraries
Date: Sun, 09 Jul 2017 09:23:59 +0000
Message-ID: <10597.c313908853@nixpkgs.nixlore.dev>
In-Reply-To: <10597@nixpkgs.nixlore.dev>
References: <10597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10597#issuecomment-313908853
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I used your method to make the python layer (using anaconda mode) in Spacemacs work. It's easier than loading all "IDE" dependencies in every shell.nix for every Python project I'm working on. However it appears not all anaconda mode dependencies are available, but the layer no longer complains. The building of a custom python environment should be encouraged as the way to make things like this work. Although I wonder if this method is used for other languages like nodejs... etc. This does mean that for a proper dev environment you tend to have a user-profile language interpreter with minimal dependencies to make your IDE work, while having project specific interpreters inside a nix-shell. The downside is that usually layer/mode features that use the interpreter or compiler won't be using the project specific interpreter/compiler specified in the nix-shell, you just have to use a separate terminal to perform those actions, and you can't run everything inside emacs.

FYI, with spacemacs, one can launch a terminal inside, and then run nix-shell inside there.

For reference this is my `pythonEnv` inside `config.nix`:

```nix
          # custom python environment with python packages embedded
          # nixos isolates each language specific dependency, they are not automatically exposed to the interpreter
          # note that this should not be used for development
          # only for IDE integration and experiments
          pythonEnv = with pkgs; buildEnv {
            name = "pythonEnv";
            paths = [
              (with python27Packages; python.buildEnv.override {
                  extraLibs = [
                    setuptools
                    numpy
                  ];
              })
              (with python35Packages; python.buildEnv.override {
                  extraLibs = [
                    setuptools
                    jedi
                    flake8
                    numpy
                    isort
                    yapf
                    pytest
                  ];
              })
            ];
          };

```
