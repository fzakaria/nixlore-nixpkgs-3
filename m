From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] programs.zsh.syntax-highlighting: support custom highlighting patterns
Date: Sat, 29 Apr 2017 11:29:19 +0000
Message-ID: <25323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25323
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Last week I improved several parts of the ZSH module. However I didn't find enough time to implement custom pattern support for `zsh-syntax-highlighting` which I managed to do now.

I checked all configurations using the following command:

```
NIXOS_CONFIG=`pwd`/vmtest.nix nixos-rebuild -I nixpkgs=$HOME/Projects/nixpkgs/ build-vm
```

- Test with proper configuration
It works fine when using a configuration like this:
``` nix
{
  # ...
  programs.zsh = {
    enable = true;

    syntax-highlighting = {
      enable = true;
      highlighters = [ "main" "pattern" ];
      patterns = [
        ["rm -rf *" "fg=white,bold,bg=red"]
        ["vim *" "fg=white"]
      ];
    };
  };
}
```

- Assertion: it should break when configuring patterns, but the `highlighters` option doesn't contain the pattern highlighter:

``` nix
{
  # ...
  programs.zsh = {
    enable = true;

    syntax-highlighting = {
      enable = true;
      highlighters = [ "main" ];
      patterns = [
        ["rm -rf *" "fg=white,bold,bg=red"]
        ["vim *" "fg=white"]
      ];
    };
  };

}
```

- Assertion: it should break if a pattern contains more than two elements of type string (it seems as `nix` doesn't know tuples, so I had to write an assertion to ensure that only two elements are present in the list which represents one highlight pattern):
``` nix
{
  # ...
  programs.zsh = {
    enable = true;

    syntax-highlighting = {
      enable = true;
      highlighters = [ "main" "pattern" ];
      patterns = [
        ["rm -rf *" "fg=white,bold,bg=red" "blub" "foo"]
      ];
    };
  };

}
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
GitHub: https://github.com/NixOS/nixpkgs/pull/25323
base-commit: ef91b6d3e91b2200de9c0e758b0412252934bdb5
