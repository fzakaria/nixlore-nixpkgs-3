From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] kde_applications: 18.12.03 -> 19.04.1; kdeFrameworks: 5.56 -> 5.58; plasma-5: 5.15.3 -> 5.15.5
Date: Mon, 22 Apr 2019 18:54:09 +0000
Message-ID: <60035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60035
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Some work will need to be done to make some application work.

Fixed apps:
- [x] akonadi
- [x] kdegraphics-thumbnailers
- [x] kdenlive
- [x] kdepim-runtime
- [x] kio-extras
- [x] kcalc
- [x] kmail

~kdenlive is trying to download https://github.com/rttrorg/rttr during build~

~kdepim-runtime error:~
```
[ 31%] Building CXX object resources/facebook/CMakeFiles/facebookresourcelib.dir/listjob.cpp.o
In file included from /build/kdepim-runtime-19.04.0/resources/facebook/listjob.cpp:18:0:
/build/kdepim-runtime-19.04.0/resources/facebook/listjob.h:23:10: fatal error: AkonadiCore/Item: No such file or directory
 #include <AkonadiCore/Item>
          ^~~~~~~~~~~~~~~~~~
```
the plasma5 test is passing and every dependencies are cached on https://nyanloutre.cachix.org

any help is welcome

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60035
base-commit: 4ee5fff97ccc432e0f8bbdc616d7a7b169fbbbf6
