From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] longview service: don't write passwords to nix store
Date: Sun, 26 Mar 2017 22:15:12 +0000
Message-ID: <24366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24366
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `services.longview.{apiKeyFile,mysqlPasswordFile}` options as alternatives to `apiKey` and `mysqlPassword`, which still work, but are deprecated with a warning message.

Related to #24288.

###### Motivation for this change

Security.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

*Testing note*: This PR is rebased to master branch but I actually did the testing on nixos-unstable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24366
base-commit: eab30996bd6a8ed2b74f49276146fab8c6d17597
