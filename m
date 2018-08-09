From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] redshift/geoclue/localtime: progress in fixing agent confusion
Date: Thu, 09 Aug 2018 15:09:45 +0000
Message-ID: <44820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44820
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Partially fixes https://github.com/NixOS/nixpkgs/issues/44725.

`geoclue` recently started requiring an authorization agent in order for clients to get data. For example, they provide a demo agent that asks the user via a notification if they want to allow the application access to their location.

DEs are supposed to provide their own agent, but only GNOME does so. However, we can use the demo agent provided by geoclue. AFAICT, this needs to run as a user service, because it is associated with the user who makes the requests.

This makes `redshift` work again (albeit with an annoying notification prompt), after a bit more wrangling because the agent also expects a valid `.desktop` file and appears to check that the executable exists.

However, I couldn't make `localtime` work, because it runs as a *system* service, and there isn't an agent for it's UID. I think the thing to do would be to make it run as a user service, but my preliminary hacking was not enough to make this work.

cc @garbas  @yegortimoshenko  as maintainers of relevant packages.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44820
base-commit: e27d1b802c013777eccbf3ef6862e8c6bb4840aa
