From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/httpd: support overridable virtual hosts
Date: Sat, 09 Nov 2019 13:43:17 +0000
Message-ID: <73113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73113
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have split this PR into multiple commits to make it easier to review. Ignoring white space also helps in a few places. Before merging all commits should be squashed as the commits individually break various things.

###### Motivation for this change
- the `virtualHosts` option is of type `listOf` instead of `attrsOf` which doesn't allow users to modify a `virtualHost` once created
- each `virtualHost` defined is specific to either `http` or `https` which makes it extremely difficult to implement integration with `security.acme.certs`
- `httpd` module code is overly complex
- `httpd` module has fallen far behind the `nginx` module and as a result isn't used by many people on nixos

###### Things not yet done
- [x] merge a PR to rewrite of the `awstats` module, with [offer to do so](https://github.com/NixOS/nixpkgs/pull/72961#issuecomment-552080171) generously provided by @aristaeus
- [x] rewrite examples in the nixos manual under the [abstractions](https://nixos.org/nixos/manual/#sec-module-abstractions) section of the manual which reference `services.httpd`, something which @samueldr may have some ideas on
- [x] write release notes
- [x] squash all commits into a single before merging this PR

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73113
base-commit: d5bbb86bcb70cf3a5b252bd5d6d7d17b3e7921eb
