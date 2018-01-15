From: "antonxy" <antonxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Lightworks: use old portaudio 2014
Date: Mon, 15 Jan 2018 12:31:06 +0000
Message-ID: <33899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33899
X-GitHub-Login: antonxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Lightworks crashed at startup because of a breaking ABI change from PortAudio 2014 to 2016, see  https://github.com/NixOS/nixpkgs/pull/25552#issuecomment-356940886 for more details.

I added a portaudio2014 package for the old version of portaudio so lightworks can use this until a lightworks version using the new portaudio is released.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/33899
base-commit: 1775b036bb20f82a126d6fe0edfadb502277c646
