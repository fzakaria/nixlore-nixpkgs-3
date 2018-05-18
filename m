From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] autojump: rework
Date: Fri, 18 May 2018 14:18:03 +0000
Message-ID: <40725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40725
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Modernize the package, fix fish completion, and update URLs.

- `fetchurl` -> `fetchFromGitHub`
- Update URLs: joelthelion -> wting
- `mkdir` + `cp` -> `install`
- Use `-z` flag to set `zshshare_dir`
- Add me to `meta.maintainers`
- Use `rec`-ursive `version` instead of `let`
- `meta`: `with stdenv.lib; ...`

**N.B.** I've only tested `fish` completions.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40725
base-commit: e86be6919ad24ed4ecf9cc85cbee30d6939a7c29
