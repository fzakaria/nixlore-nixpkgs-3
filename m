From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/xonsh: source NixOS environment
Date: Sun, 05 Apr 2020 09:22:13 +0000
Message-ID: <84330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84330
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without doing that, xonsh is unusable as login shell.

~~:warning: Note that even with that change, setting `users.users.<name?>.shell` to `xonsh` for my user **prevents me from successfully logging into GNOME 3 from GDM** (and maybe prevents any graphical login - didn't test with other login managers or DEs / WMs, yet). But at least I get a usable xonsh shell in text mode (virtual terminal accessible with Ctrl-Alt-F1 etc.), which I didn't get without this change. (Without the change, xonsh _would_ start on login, but would be nearly unusable as almost all external commands would have to be invoked through their absolute path, because they wouldn't be on `$PATH`.)~~

###### Motivation for this change

If a shell can be allowed as an interactive login shell (and NixOS option [`programs.xonsh.enable`](https://nixos.org/nixos/options.html#programs.xonsh.enable) does that, if I understand correctly), it should be usable as a login shell, and logging into it should yield that shell in a usable state.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix run nixpkgs.nixpkgs-review -c nixpkgs-review pr 84330`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

----

Result of `nixpkgs-review pr 84330` [1](https://github.com/Mic92/nixpkgs-review)
[empty]

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84330
base-commit: 5d4162e9f99bda75a019df82158ef76b0f75faf3
