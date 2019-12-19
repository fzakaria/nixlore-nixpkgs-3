From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kbfs, nixos/keybase, nixos/kbfs: fix KBFS, add enableRedirector option
Date: Thu, 19 Dec 2019 06:27:33 +0000
Message-ID: <75922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75922
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

KBFS wasn't working on my system using the NixOS module, so I updated the systemd services to mirror the [upstream service files](https://github.com/keybase/client/tree/master/packaging/linux/systemd). Comments from upstream are included, and the main changes are:

- Use the `notify` service type which is now supported upstream.
- Set `KEYBASE_SERVICE_TYPE=systemd` in the environment for `keybase.service`; this is apparently what fixed the issues between the keybase and kbfs on my system.
- Read the service environment from `$XDG_CONFIG_DIR/keybase/keybase{.autogen}.env`, which is populated by the `keybase ctl init` command as specified in the [documentation](https://keybase.io/docs/linux-user-guide#systemd-and-running-headless-keybase). This is entirely optional and my setup works without doing this.

I also wanted to run `keybase-redirector` on a multi-user machine, so I added `config.services.enableRedirector`. This requires the following shenanigans:

- Build the redirector binary as part of the `kbfs` package.
- `/keybase` needs to exist; use `systemd.tmpfiles.rules` to add it and clean it up if `enableRedirector` is disabled. If there is a standard way to do this for user services, I'd be happy to change this.
- Make a `setuid` wrapper for `${pkgs.kbfs}/bin/redirector`, named `keybase-redirector` for consistency with the documentation and other distributions.
- I'm happy to not do any of this, by the way, or change to a `setpcap` wrapper instead; however, the redirector calls `setreuid` and thus would require `CAP_SYS_ADMIN` anyway.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @rvolosatovs @bennofs @np

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75922
base-commit: 6fc0d88cfae7193d9f7b5fdde79135ab58a96ebe
