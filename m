From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovim: add standalone module to configure it
Date: Fri, 15 Mar 2019 03:43:48 +0000
Message-ID: <55635.c473148186@nixpkgs.nixlore.dev>
In-Reply-To: <55635@nixpkgs.nixlore.dev>
References: <55635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55635#issuecomment-473148186
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that works as is but I merged some update from my main branch to reflect current changes.

@timokay thanks for the great feedback, I will adjust the PR once I finalize it to match the current determistic behavior. In this PR I use the nix system module rather than the nixos one, e.g., I pass a config (merged via the module system) when building neovim

For instance in my overlay I have:
```
   # this generates a config appropriate to work with the passed derivations
  # for instance to develop on a software from a nix-shell
  genNeovim = drvs: userConfig:
    with super;
    let
      requiredPythonModules = lib.debug.traceVal (super.python3Packages.requiredPythonModules drvs);

      # Here we generate a neovim config that allows to work with the passed 'drvs'
      # for instance adding the python propagatedBuildInputs if needed
      # or haskell ones if it's a haskell project etc.
      generatedConfig = {
        extraPython3Packages = compatFun (requiredPythonModules);
        # haskellPackages
        # TODO do the same for ruby / haskell
      };

      finalConfig = super.neovimConfig (
        super.lib.mkMerge [
          # project specific user config
          userConfig
          # my miniimal global config, when I am out of a nix-shell
          # the plugins/environments I always want available
          self.neovimDefaultConfig
          # a config generated from the input 'drvs' with an appropriate development
          # environment.
          generatedConfig
        ]
      );
    in
      wrapNeovim neovim-unwrapped-master (finalConfig);

```
and in my shell.nix for the python (in the future all languages) project I develop on, I have a `my_neovim = genNeovim [ my_python_project] {} ` and it generates a neovim configuration with a python/haskell environment adapted to develop for this project.
