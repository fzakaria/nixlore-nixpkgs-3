From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/httpd: modernize module standards
Date: Sun, 12 Apr 2020 01:15:18 +0000
Message-ID: <85043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85043
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- security
- performance
- promote modern standards

Under what scenario **might** the new defaults in this PR not be right for you?
- if you use `services.httpd.enablePHP` - you should read upstream `httpd` documentation and carefully decide if you want to have `services.httpd.mpm` set to `event` and `services.httpd.virtualHosts.<name?>.httpd2` set to `true`
- if you use `services.httpd.enablePerl` - again, carefully read upstream `httpd` documentation and carefully decide if you want to have `services.httpd.mpm` set to `event` and `services.httpd.virtualHosts.<name?>.httpd2` set to `true`
- if you use `services.httpd.virtualHosts.<name?>.enableUserDir` and your permissions aren't loose enough you might want the `httpd` master process to run as `root`
- if you use either `services.httpd.enablePHP` or `services.httpd.enablePerl` you should take special care with your ssl certificates as the same user executing your `perl` and `php` scripts will have at least read access to your ssl certificates

To put the above points into context... it is 2020 and you **probably** shouldn't be using `enablePHP`, `enablePerl`, `enableUserDir`, or setting `services.httpd.mpm` to `prefork` unless you are supporting legacy code which can't or won't be updated.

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

cc  @FPtje @immae @redvers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85043
base-commit: d3a41f3c23b5f7b88613f57d6c7f6b86d662df55
