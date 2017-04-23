From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add more configuration options for zsh-syntax-highlighting
Date: Sun, 23 Apr 2017 15:36:44 +0000
Message-ID: <25153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25153
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:warning: __BC Break:__ I moved the entire zsh-syntax-highlighting stuff out into its own module which breaks compatibility with older distro versions.

###### Motivation for this change

(similar to #25140)

I'd like to have a fully declarative configuration for my ZSH which consists of nix expressions.
Right now it's already possible to enable zsh-syntax-highlighting globally using `programs.zsh`, but it's not possible to set the `highlighters` option using nix expressions which is used to configuration which highlighters should be used by `zsh-syntax-highlighting`.

I tested it in a test VM using the following configuration:

``` nix
{
  # ...
  programs.zsh = {
    enable = true;

    syntax-highlighting = {
      enable = true;
      highlighters = ["main" "brackets"];
    };
  };
}
```

I created the VM using the following command:

```
NIXOS_CONFIG=`pwd`/vmtest.nix nixos-rebuild -I nixpkgs=$HOME/Projects/nixpkgs/ build-vm
```

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25153
base-commit: 4700da04ca02c486942e4eaf7f3cee63fd676537
