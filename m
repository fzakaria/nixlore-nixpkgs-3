From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fdm: 1.8 -> 1.9.0.20170124
Date: Sat, 04 Nov 2017 10:51:52 +0000
Message-ID: <31238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31238
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Version bump
_and_ sf.net repo does not exist anymore so this updates homepage and src (part of #30636 )
_and_ fetching a recent commit rather than plain v1.9 so we get these fixes :

- [Use-after-free](https://github.com/nicm/fdm/commit/71a3ff139deaa5bfb83d3f2dac49f91346ad1d14)
- [Disable insecure stuff that OpenSSL leaves enabled by default](https://github.com/nicm/fdm/commit/b9248206fa5f725753dc7fb721b9b6f977d50ec8)
- [No more SF mail address](https://github.com/nicm/fdm/commit/766fcf6a4d6ccb83ea607e26cdd72ae216c05703) (man pages refresh)

cc @7c6f434c as maintainer : can you check I'm not messing up your `update-walker` process here?

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31238
base-commit: eafd703a63a598a33028aca6f1349544dfd09b65
