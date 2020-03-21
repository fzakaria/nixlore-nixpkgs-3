From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] phpactor: init at 0.14.1
Date: Sat, 21 Mar 2020 01:20:54 +0000
Message-ID: <83045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83045
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Creates a basic package for [phpactor](https://phpactor.github.io/phpactor/) using [composer2nix](https://github.com/svanderburg/composer2nix). `phpactor` is a completion, refactoring and introspection tool for PHP codebases and can be used e.g. with `deoplete-phpactor` like this:
``` nix
with import ./. { };

let p = neovim.override {
  configure.vam = {
    knownPlugins = pkgs.vimPlugins;
    pluginDictionaries = [
      { name = "deoplete-nvim"; }
      { name = "deoplete-phpactor"; }
    ];
  };
  configure.customRC = ''
    let g:deoplete#enable_at_startup = 1
    let g:phpactorPhpBin = '${php}/bin/php'
    let g:deoplete#auto_complete_delay=120
    let &runtimepath.=',${phpPackages.phpactor}'
  '';
}; in
  symlinkJoin {
    name = "phptest";
    paths = [ p ];
    nativeBuildInputs = [ makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/nvim \
        --prefix PATH : "${phpPackages.phpactor}/bin"
    '';
  }
```
Things to be fixed before merging:

* `$out/bin` contains additional executables like `composer` that should be removed
* Pin `phpactor` version in `pkgs/development/interpreters/php/packages/phpactor/composer.json` rather than using a wildcard.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83045
base-commit: 9462109fb89391edd42d60bdcd61e70584355280
