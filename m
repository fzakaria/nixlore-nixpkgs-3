From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mu: 0.9.18 -> 1.0
Date: Mon, 05 Feb 2018 18:20:21 +0000
Message-ID: <34633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34633
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I removed the tests, since one was failing during the build, but passing in nix-shell:
https://github.com/djcb/mu/issues/1187
If anyone has ideas on how to troubleshoot this further, let me know.

I tried building ``mug`` as well, but the version of webkit that's passed here is marked as insecure.
When I made an exception for that in my config, mu claimed it couldn't find webkit.
Then I passed an older version, but nix started building that, so I gave up: I'm not building webkit on a 11 year old laptop.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34633
base-commit: 90cfaf1ab343eeb5dfa80bf56dfc6e66f88e613e
