From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pythonPackages.celery: 4.4.0 -> 4.4.2
Date: Wed, 18 Mar 2020 19:48:27 +0000
Message-ID: <82871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82871
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
noticed it was broken when reviewing another package

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
[21 built (1 failed), 5 copied (1.4 MiB), 0.3 MiB DL]
error: build of '/nix/store/46fqim9hajz3fj55fd3ifaizylpp5g30-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/82871
4 package failed to build:
python38Packages.celery python38Packages.django-raster python38Packages.djmail python38Packages.flower

22 package built:
python27Packages.billiard python27Packages.celery python27Packages.flower python27Packages.kombu python37Packages.billiard python37Packages.celery python37Packages.django-raster python37Packages.djmail python37Packages.flower python37Packages.kombu python37Packages.sentry-sdk python38Packages.billiard python38Packages.kombu sourcehut.buildsrht sourcehut.dispatchsrht sourcehut.gitsrht sourcehut.hgsrht sourcehut.listssrht sourcehut.mansrht sourcehut.metasrht sourcehut.pastesrht sourcehut.todosrht
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82871
base-commit: 2f9d7615f54825f08df3b5e1f7445d1a84c9fd25
