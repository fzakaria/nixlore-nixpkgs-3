From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] discourse: init at 2.4.1
Date: Thu, 26 Mar 2020 18:04:42 +0000
Message-ID: <83438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83438
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Discourse NixOS support.

###### Things done

Packaged two main components - rails application and mail forwarding utility.
Rail application has one major problem - it cannot compile javascript assets - `assets:recompile` fails on `SIGTERM` when trying to use `mini_racer`. Ping @zimbatm according to IRC logs.
Assets compilation is now restricted to `css` only. (Btw asset compilation needs database access which is why it is running in `preStart`).

The application also doesn't quite  like running from other places than its root directory so we "abuse" `tmpfiles` to create `/var/lib/discourse` with all the files. I've tried to do this selectively but hit weird errors with rails loader.

Only basic vhost locations are configured and might need improvements according to https://github.com/discourse/discourse/blob/master/config/nginx.sample.conf#L90

###### Things to do

- [ ] Fix javascript asset compilation (`mini_racer SIGTERM`)
- [ ] Improve `nginx` locations
- [ ] Find co-maintainers
- [ ] Consider adding option to enable performance tweaks for pg/redis

###### Formalities

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83438
base-commit: 86af0de55298d36e1d1cdc048ece41d0cfdd172a
