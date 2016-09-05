From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] linphone: 3.8.5 -> 3.9.1, remove lime support
Date: Mon, 05 Sep 2016 23:07:22 +0000
Message-ID: <18334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18334
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Build was broken (http://hydra.nixos.org/build/39883461) due to linphone requiring polarssl. Since we upgraded to mbedTLS this breaks.

```
Edit: Here's the link to a discussion on the ML about mbedTLS adoption: 
http://lists.nongnu.org/archive/html/linphone-developers/2015-12/msg00042.html 
I could not find any updates
```

I bumped the version to the latests available preconfigured tarball and disabled LIME (the component that uses polarssl for encrypted IM).

There are newer (not preconfigured) "releases" on github, but they need `bctoolkit` which is not packaged (not going to package because I doubt there is interest for linphone on nixos).

**I don't have SIP so I can't test if it works beyond running the binary.**

CC: #18209
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18334
base-commit: dcfc5fdbf3c8883f212eece3402897f3ff21acf5
