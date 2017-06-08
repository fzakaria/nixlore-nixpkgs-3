From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Spamassassin service updates
Date: Thu, 08 Jun 2017 14:11:34 +0000
Message-ID: <26470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26470
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
this PR can now be merged as i revied and tested it once more.

new bits in this PR include:
- spamassassin now has all of peti's required perl package dependencies given: `Mail::SPF` is now packaged among some other perl libraries added to perl-packages.nix
- `sa-update` understands now --siteconfigpath and therefore we can remove /etc/spamassassin completely (added via patch, see https://bz.apache.org/SpamAssassin/show_bug.cgi?id=7434)
- `sa-learn` not tested yet (but also not changed)
- `sa-update` is now run as `spamd` user (not as `root`) and is also run once a day via `systemd`
- `service.spamassassin` uses an environment to store the configuration files: `local.cf` and `init.pre`

@peti 
what do you think about this? the script requries a manual removal of /etc/spamassassin, so merge your configurations into `services.spamassassin.config` and `services.spamassassin.initPreConf`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/26470
base-commit: d17bcfc5f088d487da65d4ec9a2dc1990c912319
