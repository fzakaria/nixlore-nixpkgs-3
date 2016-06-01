From: "h2horn" <h2horn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] Seafile: service and refactor
Date: Wed, 01 Jun 2016 15:06:52 +0000
Message-ID: <15900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15900
X-GitHub-Login: h2horn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Seafile service, running a full seafile server.
- To build the seafile server, i had to change the existing seafile-shared package and renamed it to one seafile package.
- I updated all versions to 5.1.2-server tag, seafile-client (version 5.0.7) builds fine
- added a bunch of django python packages for seahub

Service file could use some more options:
- all databases are sqlite (seafile defaults)
- configured to run in fastcgi mode behind Nginx/Apache (see http://manual.seafile.com/deploy/deploy_with_nginx.html)
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15900
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
