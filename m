From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mariadb: do not delete runtime plugins from package
Date: Sat, 22 Feb 2020 01:40:02 +0000
Message-ID: <80768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80768
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I need `dialog.so` available to my `mysql` binary. I don't believe these `.so` files should be deleted because they are (all?) used by the `mysql` binary itself, not just something you would link against in a `.dev` output.

Here is the current problem, which this PR fixes:
```
[nix-shell:~]$ mysql --enable-ssl -h $HOST -u $USER -p
Enter password: 
ERROR 1045 (28000): Plugin dialog could not be loaded: /nix/store/jb0xzlcvk4b927j40424yx8775x4wn2s-mariadb-client-10.3.18//nix/store/jb0xzlcvk4b927j40424yx8775x4wn2s-mariadb-client-10.3.18/lib/mysql/plugin/dialog.so: cannot open shared object file: No such file or directory
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80768
base-commit: 4fc354411b681f2905b6c8926c4568715ccefc5c
