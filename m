From: "psychomario" <psychomario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] pythonPackages.voltron: init at 0.1.7
Date: Sun, 25 Dec 2016 00:54:17 +0000
Message-ID: <21398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21398
X-GitHub-Login: psychomario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add the [voltron](https://github.com/snare/voltron) package and required dependencies:

 - requests-unixsocket
 - pysigset
 - blessed
 - Flask-RESTful
 - aniso8601
 - scruffington
 - voltron

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
Note that for testing purposes I had to recompile my gdb to use the full version of python27 due to the curses library not being there. This is likely due to my own stupidity.

Python27, Python3{3,4,5,6} all compile, fully tested with Python27.

Apologies if I've done this completely wrong, I'm very new to this packaging format.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21398
base-commit: f49a23c28e8382d60136efeb3ef47844fe9da6fb
