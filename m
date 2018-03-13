From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Gitea postgres autocreate database
Date: Tue, 13 Mar 2018 18:41:08 +0000
Message-ID: <36924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36924
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Before these changes it was required to enable postgres yourself and set up a role and everything to be able to use it.

After these changes it does all of this for you:
```
  # Gitea
  services.gitea.enable = true;
  services.gitea.appName = "My Git Service";
  services.gitea.rootUrl = "http://git2.example.com/";
  services.gitea.database.type = "postgres";
  services.gitea.database.password = "this-is-my-database-password";
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36924
base-commit: f6cdd2f5f7def7c275fa81645509830ac709eb69
