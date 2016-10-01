From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix device wait in containers
Date: Sat, 01 Oct 2016 12:43:19 +0000
Message-ID: <19128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19128
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

It irks me that configuring the network inside the containers works different then outside of the containers. And all because inside the container there is no udev to tell systemd that a network device is already present. The most specific case where the problem bit me is when moving physical interface into the container. With this patch there is finally a way this can work without writing ip-commands by hand.

Based upon the idea from @bosu in #9836 I wrote tests and added code to make network configuration inside containers work the same as outside. There are also new tests for using physical interfaces inside the container, put the physical interface in a bridge, in a bond and in a bond which is put in a bridge.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19128
base-commit: b48dafee8d910657736c2ced959ef0d64482e335
