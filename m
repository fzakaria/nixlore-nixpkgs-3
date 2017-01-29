From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox-bin: Add gpg verification to updater
Date: Sun, 29 Jan 2017 15:55:13 +0000
Message-ID: <22270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22270
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Turns out the sha's changed because of build2 vs build3:

http://ftp.mozilla.org/pub/firefox/candidates/51.0.1-candidates/build3/SHA512SUMS vs http://ftp.mozilla.org/pub/firefox/candidates/51.0.1-candidates/build2/SHA512SUMS               

(thanks to jcristau on mozilla's IRC for answering my question on a weekend! :) )

Made this PR as a sanity-check in the future. Opinions?

cc @taku0 @garbas @ttuegel @joachifm 

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22270
base-commit: a8b69884669298f39703817438a9393ca9fa5ebd
