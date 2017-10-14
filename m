From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix munin_stats plugin when running munin-node only
Date: Sat, 14 Oct 2017 21:07:48 +0000
Message-ID: <30426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30426
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

If you run munin-node without having munin-cron on the same machine, the automatically enabled munin_stats plugin which prints general statistics fails on every munin call (i.e. every 5 minutes):
```
munin-node: Error output from munin_stats:
munin-node: Error in tempfile() using template /var/run/munin/XXXXXXXXXX: Parent directory (/var/run/munin/) does not exist at /nix/store/dr4inq7f91d62mbr7qphhmxf8320i44r-munin-2.0.33/lib/perl5/site_perl/Munin/Plugin.pm line 280.
munin-node: Service 'munin_stats' exited with status 2/0.
```
Happens on 17.09 and master. This is because munin-node does not create the `MUNIN_PLUGSTATE` directory `/var/run/munin`. This is fixed with 95bb82d by using systemd.tmpfiles, would be nice to get this cherry-picked to 17.09. 086c0e6 converts munin-cron to systemd.tmpfiles as well, but that commit is not necessary to fix this issue (and not strictly necessary at all, of course. Is there a policy regarding mkdir+chown activationScripts vs. systemd.tmpfiles?)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30426
base-commit: 874a3c033cabc7882651210aa261d2a3176c8d19
