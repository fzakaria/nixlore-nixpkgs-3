From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Bluez fixed test scripts & bumped to 5.48
Date: Thu, 04 Jan 2018 15:55:04 +0000
Message-ID: <33424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33424
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I started playing around with bluez and a new bluetooth headset so I discovered the scripts in `bluez.test` aren't working since the dbus bindings aren't properly provided. Also bumped the version to the latest upstream release with a couple of bug fixes [1]:
```
-	Fix issue with subscriptions for unpaired devices.
-	Fix issue with handling A2DP and no available SEP.
-	Fix issue with handling AVCTP change path support.
-	Fix issue with handling AVCTP browsing channel.
-	Fix issue with handling AVCTP passthrough PDUs.
-	Fix issue with handling detaching of controller.
-	Fix issue with handling start discovery results.
-	Fix issue with handling non-connectable devices.
-	Fix issue with handling unused parameter in WriteValue.
-	Add support for service side AcquireWrite and AcquireNotify.
-	Add support for providing address type information.
-	Add support for cable based authentication and pairing.
-	Add support for Bluetooth Low-Energy battery service.
-	Add support for BTP client for qualification testing.
-	Add support for additional Mesh control functionality.
-	Mark advertising manager APIs as stable interfaces.
```
[1] https://git.kernel.org/pub/scm/bluetooth/bluez.git/commit/?h=5.48&id=0d1e3b9c5754022c779da129025d493a198d49cf

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/33424
base-commit: d756dee2279eb212fba819f98f7ae87945d99d38
