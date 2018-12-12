From: "ottidmes" <ottidmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] configure the evaluation of modules in a modular way
Date: Wed, 12 Dec 2018 01:36:48 +0000
Message-ID: <51894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51894
X-GitHub-Login: ottidmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
After realizing that all solutions I could come up with to replace the lib module argument in my NixOS configuration had some shortcoming or another (#51797), I realized that was I really just wanted to be able to do, was to supply arguments to `nixos/lib/eval-config.nix` based on my configuration (i.e. as part of my configuration). This would allow me to supply my configuration with a custom lib in a pure manner, i.e. no ad hoc extension mechanism through an impure environment variable, and would work with all existing code. Of course this purity cannot be enforced, you could always still call `getEnv` or similar, but this solution should not reduce purity to my knowledge. If it does, please do tell. This solution also addresses the non-modular arguments to `evalModules`, because except for the `modules` attribute to determine the `configureModules` attribute, everything else can be set through this `configureModules` attribute. And all the convenience attributes have been kept, but rewritten to their modular equivalent, so they could now be considered syntax sugar when using `configureModules`, but will still be allowed non-modular when supplied directly to `nixos/lib/eval-config.nix` for backwards compatibility. I thought it best to only allow the one module to have a `configureModules` attribute, which ought to be the entry point (e.g. `/etc/nixos/configuration.nix`), but unless it is safe to assume the first item in the list of modules is this entry point, I have no way to enforce this.

I have tested it with some complex configurations, but the code is not yet ready for a potential merge it its current state, so keep this in mind when giving feedback, but I thought it best to already make a PR so I could already get feedback, so that I know sooner rather than later whether it is a good idea to begin with and what I could do to refine it. Here is an example of it in use:
```nix
{
  configureModules = {
    lib = import ../../shared/lib;
  };

  imports = [
    ./main.nix
  ];
}
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51894
base-commit: ad3e9191d16722ea3eec32f4cd689eea730f39f6
