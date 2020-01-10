From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] nixos/mailman: lots of big improvements
Date: Fri, 10 Jan 2020 15:01:49 +0000
Message-ID: <77444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77444
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Our current Mailman module is quite lacking in a number of ways, **including security issues**:

- Rather than being pulled in as a normal package, files from mailman-web were copied into Nixpkgs and modified. So updating mailman-web would be extremely difficult.
- It was not possible to override mailman-web settings, which I suspect would be required for almost all deployments.
- Security-sensitive things like `SECRET_KEY` were hard coded in these config files, meaning that not only were they stored in the Nix store, **they were the same for all NixOS users**.
- The Hyperkitty API key was set as a NixOS option and stored in the Nix store.
- Mailman web could only be run behind Apache httpd, rather than other popular web servers like uwsgi.
- The Mailman service would not be restarted if its configuration file changed.
- The mailman and mailman-web packages were not usable as normal packages, especially to non-NixOS users — they were only useful as installed and overridden by the module.
- The module directly set order-dependent array values for Postfix configuration, meaning a user could not reliably further override those values in other modules without `mkForce`.
- Custom archivers were basically impossible to use.

With these changes, all of these problems are resolved, and the Mailman module is much more useful. I’ve been using it pretty much like this for months, and it has worked perfectly.

Where necessary, I’ve explained the rationale for each change in more detail in the commit message. I strongly recommend reviewing commit by commit to understand why each change was made.

I’ve retained backwards compatibility as much as was practical, but some small changes will be required by users. The `hyperkittyApiKey` setting no longer makes sense, for example, and users will be required to set some Postfix configuration for reasons described above. All of this will be guided by error and warning messages.

Fixes #77274.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77444
base-commit: ba265813df77f9f61f2cdb1d7627a5fa0cb41d95
