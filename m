From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] electrum: 3.0.3 -> 3.0.4
Date: Sun, 07 Jan 2018 02:23:15 +0000
Message-ID: <33548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33548
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the release notes [1]:

>   Fix a vulnerability caused by Cross-Origin Resource Sharing (CORS)
>   in the JSONRPC interface. Previous versions of Electrum are
>   vulnerable to port scanning and deanonimization attacks from
>   malicious websites. Wallets that are not password-protected are
>   vulnerable to theft.

See this [2] for explanation.

I did not even build or test that, but wanted to notify the maintainers @ehmry @joachifm @np in the first place.

As all previous versions seem to be affected, it might be necessary to backport to 17.09? As far as I can tell, the `electrum` developers fixed only the recent version.

[1] https://github.com/spesmilo/electrum/blob/3.0.4/RELEASE-NOTES
[2] https://github.com/spesmilo/electrum/issues/3374

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33548
base-commit: d1c81e29c35365f17f165af4783a7af77ee50d46
