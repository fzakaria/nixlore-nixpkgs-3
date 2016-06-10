From: "zohl" <zohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tt-rss service: init at 16.3
Date: Fri, 10 Jun 2016 20:53:58 +0000
Message-ID: <16132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16132
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds Tiny Tiny RSS service.
I tested only basic functionality (i.e. without Sphinx, email notifications etc.), but added the corresponding options.

The service does only half a job (database initialization and feed updates). In order to access the interface there should be a web-server with php application server and a database with already created user.
Here is example how to do it with `nginx` and `php-fpm`:
https://gist.github.com/zohl/05c1e5830dc0c898a8808204fedbf76b

Since db initialization scripts are quite aggressive (they purge all the data and create the schema from scratch), they will be called only if the database contains no data. There is a little chance that the output format of `psql` or `mysql` will be different and the things will go wrong. But even so, the only non-desirable effect would be missed schema initialization.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16132
base-commit: 82f087944b70e2046ea63d23bf07561b29a34758
