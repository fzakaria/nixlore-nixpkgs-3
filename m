From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.PyRSS2Gen: fix sha256
Date: Tue, 16 May 2017 07:46:09 +0000
Message-ID: <25822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25822
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

The old hash caused version 1.0 version to be installed instead of 1.1, for some
reason.

With old hash:
```
$ nix-shell --pure -p pythonPackages.PyRSS2Gen -p pythonPackages.pip --run "pip freeze"
PyRSS2Gen==1.0
```

With this fix:
```
$ nix-shell --pure -p pythonPackages.PyRSS2Gen -p pythonPackages.pip --run "pip freeze"
PyRSS2Gen==1.1
```

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25822
base-commit: 1aaeb94855d870c7c23b5cb1b8979493760975c9
