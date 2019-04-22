From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] protobuf: 3.7.0 -> 3.7.1
Date: Mon, 22 Apr 2019 10:03:52 +0000
Message-ID: <60015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60015
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix fctix mozc issue https://github.com/NixOS/nixpkgs/issues/60011
I tried to bump moz as well but it failed with various errors, this should be good enough.
```
          ^
../../unix/fcitx/fcitx_key_event_handler.cc:209:10: error: no template named 'set'; did you mean 'std::set'?
    for (set<commands::KeyEvent::ModifierKey>::const_iterator it =
         ^~~
         std::set
/nix/store/pm4rg0bdiaj5b748kncp9vf7n3x446sd-gcc-7.4.0/include/c++/7.4.0/bits/stl_multiset.h:69:11: note: 'std::set' declared here
    class set;
          ^
13 errors generated.


```
###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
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
GitHub: https://github.com/NixOS/nixpkgs/pull/60015
base-commit: 1f9943bcb0e6f52359f02eefde7af64a9307b8a9
