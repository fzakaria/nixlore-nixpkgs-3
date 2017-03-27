From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnupg*: Improve the meta set
Date: Mon, 27 Mar 2017 20:15:10 +0000
Message-ID: <24390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24390
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I thought having more consistent meta sets wold be a good idea (but especially `longDescription` is a bit redundant now...) and I tried to improve some stuff (https, description and longDescription) - what do you think?

I also noticed that gnupg1compat doesn't provide manual pages for gpg and gpgv (i.e. one has to use "man gpg2" or "man gpgv2" instead). This isn't a big problem but imho it would be nice if we could include symbolic links for that as well (and other distributions are doing that as well). But with the current approach this would probably be a bit hacky (due to the folder structure). Would it be a good idea to include an "use-flag" for this? Something like `compat` (but that's actually a bad name in this case as it could be a package - any ideas for a better name? (e.g. `legacySymlinks` `gpgSymlink`, ...) and use the following expression in pkgs/top-level/all-packages.nix:
```nix
gnupg1compat = callPackage ../tools/security/gnupg/21.nix {
  compat = true;
};
```
And simply create the links in the `postInstall` phase. And I assume we can keep the current `name` and `description` as well with the help of an if statement (depending on compat).

And for what it's worth I think we should do the same for `gnupg20` (but probably without the additional attribute name).

cc @wkennington @peti @fpletz @vrthra @roconnor

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24390
base-commit: 02e469fa045f47bde98ae0c86d5b70ae7d5427ae
