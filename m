From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/stunnel: add module
Date: Thu, 28 Dec 2017 22:35:08 +0000
Message-ID: <33151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33151
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`stunnel` is a TLS endpoint and useful in many situations, especially for services which don't have native TLS support. While it is already packaged for NixOS, there was no way to configure it.

This PR aims to provide basic configuration options for the most important settings. It is a work in progress and while already in use for server-mode configurations, it needs more testing especially with client-mode configurations.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This is my first NixOS module and I don't have that much experience yet. There are still some things I would like to accomplish:
- At least one server- or client-config needs to be present, otherwise `stunnel` won't start. Can this be checked?
- In the client-mode configuration I need to supply a path to a file containing root certificates. (ca-certificates package on most other systems) Where can I find this file on NixOS to make it the default value?
- Currently, `stunnel` runs in foreground which works pretty well. There is an option to fork into background and create a PID file, but I couldn't get that to work. Is it bad to run the process in the foreground inside the systemd service?

Thanks.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33151
base-commit: b81c65ce0a4c671db405890bcefd7f17dcb3eb9c
