From: "The-M1k3y" <The-M1k3y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/factorio: add stateDir and requireUserVerification option
Date: Thu, 23 Nov 2017 12:54:46 +0000
Message-ID: <31970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31970
X-GitHub-Login: The-M1k3y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Tested with the following configuration:
```
{ config, pkgs, ... }:

{
	services.factorio = {
		enable = true;
		autosave-interval = 10;
		description = "example";
		game-name = "example";
		stateDir = "/data/factorio";
		requireUserVerification = false;
	};
}
```
- [X] Tested with the following configuration:
```
{ config, pkgs, ... }:

{
	services.factorio = {
		enable = true;
		autosave-interval = 10;
		description = "example";
		game-name = "example";
	};
}
```
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31970
base-commit: e1c020d6a2e11005a5cd37ee04504d13532c0004
