From: "The-M1k3y" <The-M1k3y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/gogs: fixed user creation if non-default user
Date: Mon, 02 Oct 2017 14:02:22 +0000
Message-ID: <30020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30020
X-GitHub-Login: The-M1k3y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

fix for #29922

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested with the following configuration:
```
{ config, pkgs, ... }:

{
	services.gogs = {
		enable = true;

		user = "git";
		group = "git";

		domain ="git.example.com";
		rootUrl = "https://git.example.com/";

		database.path = "/data/git/data/gogs.db";
		repositoryRoot = "/data/git/repositories";
		stateDir = "/data/git/";
	};

	users.users.git = {
		isSystemUser = true;
		group = "git";
		shell = pkgs.bash;
		home = "/data/git";
	};
	users.groups.git = {};
}
```

- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Edit: fixed typo in example configuration

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30020
base-commit: 1e85d28fdc48bf816aaf74148397bd4e7d269b88
