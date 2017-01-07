From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] palemoon: init at 27.0.3
Date: Sat, 07 Jan 2017 01:47:22 +0000
Message-ID: <21726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21726
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
See #20693 

###### Things done

- [x] Tested using sandboxing
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change (new package)
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
I could build and run it fine from a nix-shell but the build fails with this error in a clean environment:
```
0:17.54 js/src> creating ./config.status
0:17.54 js/src> /nix/store/3wyrnmp1bjfqg7njx6kzj6fnzyampbf5-bash-4.3-p46/bin/bash: ./config.status: /tmp/nix-build-palemoon-27.0.3.drv-0/Pale-Moon-c09119484da17c682a66e32bacbffb: bad interpreter: No such file or directory
```
There must be something needing to be patched.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21726
base-commit: f0338024b9278b44ff97bc86778d4fd618401df8
