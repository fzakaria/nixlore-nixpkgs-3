From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] utillinux: set default wordlist for look
Date: Thu, 01 Feb 2018 09:37:53 +0000
Message-ID: <34486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34486
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[change introduced in v2.31](https://github.com/karelzak/util-linux/blob/960b779cfb47e93b50b0a1e3015e39b7cb15cae2/Documentation/releases/v2.31-ReleaseNotes#L55)
([kernel.org version](https://www.kernel.org/pub/linux/utils/util-linux/v2.31/v2.31-ReleaseNotes))

right now using look, without specifying a dictionary manually with the `-a` flag just results in the error:
```
look: /usr/share/dict/words: No such file or directory
```

###### Things done
This adds a wrapper for `look` because it uses the environment variable
'WORDLIST', with a fallback to `/usr/share/dict/words` when looking for a dictionary.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34486
base-commit: 2fb4606f38deefa76da5d853645739f2faa315de
