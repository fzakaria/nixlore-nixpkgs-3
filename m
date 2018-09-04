From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [rdy] fetchFromGitLab: escape "repo" parameter
Date: Tue, 04 Sep 2018 08:01:53 +0000
Message-ID: <46027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46027
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While packaging https://gitlab.freedesktop.org/xorg/lib/libxdmcp, I had 404 errors
while trying to fetch:

  src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "xorg";
     repo = "lib/libxdmcp";
     rev = "6d1aee0310001eca8f6ded9814a2a70b3a774896";
     sha256 = "0rn5xmh6391i9l69y613pjad3pzdilskr2xjfcir1vpk8wprvph3";
  };
seems like the / needs to be escaped.

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46027
base-commit: da333a58a35ff9f62e8a4568244c7bc186a7a551
