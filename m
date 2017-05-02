From: "jammerful" <jammerful@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nginx: Add Shibboleth Module
Date: Tue, 02 May 2017 02:28:04 +0000
Message-ID: <25423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25423
X-GitHub-Login: jammerful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adds the shibboleth plugin to nginx, and adds an nginxShibboleth package with nginx plus the shibboleth plugin. I would typically do an override, but this is for an elastic group of servers and I can't have each of them compiling nginx at launch time.

I will be adding dynamic module support to the nginx generic builder, so that there is not a proliferation of custom nginx packages. With that we can make a full nginx package can load all the nginx modules nix knows about at a user's discretion.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25423
base-commit: 207a0af06a22f5c209b58477a2bcd27069b0d1cc
