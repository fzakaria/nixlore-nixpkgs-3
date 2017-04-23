From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Add configuration params for oh-my-zsh
Date: Sun, 23 Apr 2017 07:30:33 +0000
Message-ID: <25140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25140
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

After switching to NixOS I decided to create a global ZSH profile for each of the users based on oh-my-zsh.

Unfortunately I had to set a lot of params manually using `interactiveShellInit`. This PR aims to make `oh-my-zsh` configuration easier by adding some params to be used in `configuration.nix`.

I tested it by using the following configuration in a test VM:

``` nix
{ # ...
  programs.zsh = {
    enable = true;
    oh-my-zsh = {
      enable = true;
      plugins = [ "sudo" "scala" ];
      custom = "foobar";
      theme = "norm";
    };
  };
}
```

When starting the VM (which was created by running ``NIXOS_CONFIG=`pwd`/vmtest.nix nixos-rebuild  -I nixpkgs=$HOME/Projects/nixpkgs/ build-vm``) everything worked fine.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/25140
base-commit: 0feca1abb6ebca219ebd405e0e394aed5b100236
