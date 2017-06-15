From: "jchildren" <jchildren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] antlr4_7: init at 4.7
Date: Thu, 15 Jun 2017 11:55:30 +0000
Message-ID: <26594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26594
X-GitHub-Login: jchildren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Antlr is a really useful tool for polyglot parser generation and this expression contains the tool and java run-time. Also included is the  `grun` testing rig.

I have tested that it is possible to perform the steps described in the [getting started guide](https://github.com/antlr/antlr4/blob/master/doc/getting-started.md) on my local machine as well as used it to generate parsers in java, javascript and golang.

Other run-times are not included in this expression, but they are typically installed by language specific package managers, with the exception of C++. I expect this dependency would be managed by the project using the tool however. 

`grun` gui mode is gtk dependent which may vary based on environment, but I didn't want to include them as explicit dependencies as they are not needed to use `grun` in other modes.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/26594
base-commit: 908157c6c5517b6404c7ab13b9953a02f0f76229
