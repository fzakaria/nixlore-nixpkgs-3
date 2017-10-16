From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cc-wrapper: disable POSIX compatibility
Date: Mon, 16 Oct 2017 21:35:47 +0000
Message-ID: <30483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30483
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When `POSIXLY_CORRECT` environment variable is set the script runs in sh compatibility mode, which fails because we use process piping in [utils.sh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/cc-wrapper/utils.sh#L36). This patch explicitly disables POSIX compatibility mode.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Checked by unsafe editing of script in Nix store and running the compiler on `configure` script which mysteriously failed before.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30483
base-commit: 3d1dee36927f436eb558e6155a70f4e9cda87d1d
