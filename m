From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/ceph: run unprivileged, use state directories, handle non-initialized clusters without config switch
Date: Sat, 02 Nov 2019 17:41:10 +0000
Message-ID: <72603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72603
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
    nixos/ceph: create /etc/ceph and /var/lib/ceph via tmpfiles

    We seem to be relying on those being present during runtime anyways.

    nixos/ceph: run unprivileged, use StateDirectory and tmpfiles, don't pass extraServiceConfig

    Don't pass user and group to ceph, and rely on it to drop ceps, but let
    systemd handle running it as the appropriate user.

    Use StateDirectory to create directories in
    /var/lib/ceph/${daemonType}/${clusterName}-${daemonId}.

    There previously was a condition on daemonType being one of mds,mon,rgw
    or mgr. We only instantiate makeServices with these types, and "osd" was
    special.

    In the osd case, test examples suggest it'd be in something like
    /var/lib/ceph/osd/ceph-${cfg.osd0.name} - so it's not special at all,
    but exactly the same. Worst case, we'd end up with a directory we're
    simply not using.

    Unfortunately, that's not enough, as some of these directories already
    need to exist during initialization, so we use some tmpfiles rules to
    ensure they already exist on boot, too.

    After that, we however can remove all the manual steps needed to create
    these directories.

    This also inlines the extraServiceConfig into the makeService function,
    as we have conditionals depending on daemonType there anyways.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72603
base-commit: 488e6b7a239812bf5243acf7a3f3f0054229aeab
