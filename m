From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] programs.thefuck: support shells that don't use `/etc/profile`
Date: Sun, 23 Jul 2017 07:27:07 +0000
Message-ID: <27578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27578
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The alias for `thefuck` is placed in `/etc/profile`. However shell emulators like `zsh` or `fish` don't use these scripts due to known incompatibilities with `bash`.

Therefore an optional expression which detects which shells are enable in NixOS is needed which configures the alias in all needed shell envs.

I confirmed the change using an expression like this:

``` nix
{
  zsh = { pkgs, lib, ... }: with lib; {
    programs.zsh.enable = true;
    programs.thefuck.enable = true;
    users.extraUsers.vm = {
      extraGroups = [ "wheel" ];
      password = "vm";
      isNormalUser = true;
      shell = "/run/current-system/sw/bin/zsh";
    };
  };
}
```

When booting into this generated VM (built with `nixos-build-vms`) `zsh` works fine when running `fuck` on the CLI without complaining about missing aliases.

After that I confirmed that the alias is only in the env scripts for bash and zsh (`/etc/static/zshenv`) by running `grep -R 'fuck' /etc`.

###### Things done

Please check what applies. Note that these are not hard requirements but mereley serve as information for reviewers.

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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27578
base-commit: 8977bee504234637e5649e9d800ad57d8d21dd6f
