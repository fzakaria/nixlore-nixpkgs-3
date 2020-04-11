From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Redmine server options
Date: Sat, 11 Apr 2020 15:38:18 +0000
Message-ID: <85003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85003
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR consists of three commits:

1. The primary enhancement that is introduced here is the `prefix` option that allows to specify the URL prefix where Redmine will be served. To allow it to work under, say, https://example.org/redmine instead of https://example.org/ . This commit also includes quality-of-life enhancements: the `serverAccessLog` option that allows to disable access logging that WEBrick (HTTP server that runs/hosts Redmine) performs, and addition of the `SyslogIdentifier` setting for the systemd service.
2. The `listen.address` option was added to allow specifying the IP address to listen to (which is quite desirable for security purposes); for unification, the `port` option was renamed to `listen.port`.
3. The `server` option was introduced, which allows to use the Puma HTTP server instead of WEBrick. There is a wide-spread opinion that WEBrick is badly suited for production - although I don't know if it's actually true. Also, in my configuration WEBrick had a specific problem: its access logs show IP address of reverse proxy, rather than IP address of the actual client, whereas Puma shows the client's IP address reported by reverse proxy.

The third commit has a potential problem. It relies on the `puma` gem, but its presence is not guaranteed. The Gemfile of Redmine's package includes it in the `:test` group, with the comment "For running system tests". At the minimum, this gem's specification needs to be moved to the root level of the Gemfile with the appropriate comment. It would be even better to somehow ensure its presence in the `redmine` module; I don't know if it's possible or not.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85003
base-commit: 5c72e8416984879bd7bd884a392b7c915c28171a
