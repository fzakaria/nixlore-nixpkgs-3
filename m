From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] programs.zsh: move evlauation of `${zshAliases}` after `cfg.interactiveShellInit`
Date: Fri, 18 Aug 2017 19:58:23 +0000
Message-ID: <28378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28378
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

:warning: __Caution: (possible) BC Break:__ This changes the order of operations in `/etc/zshrc` which might break several people's setups.

`cfg.interactiveShellInit` is used by modules like
`programs.zsh.oh-my-zsh`. This means that all aliases defined in
`programs.zsh.shellAliases` might be overriden which is highly
unpredictable in some cases.

__Example:__

`oh-my-zsh` overrides `ll` and `l` aliases in the core (no plugin which might be disabled), but I decided to use `exa` as `ls` replacement.
Now I tried to alias `ls` and `ll` to `exa` in `programs.zsh.shellAliases`, but it was overriden by `oh-my-zsh` as `interactiveShellInit` is evaluated after `shellAliases`.

A quickfix was to use `mkAfter`:

 ```nix
{
  programs.zsh.interactiveShellInit = pkgs.lib.mkAfter ''
    alias ls="${pkgs.exa}/bin/exa";
  '';
}
```
As you can see I create `alias` statements manually in a custom `interactiveShellInit` block, however I don't think that such hacks should be necessary to prevent such unexpectable behavior.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28378
base-commit: 7209ed6d4ba2fb150107698b4c90736dc7596c40
