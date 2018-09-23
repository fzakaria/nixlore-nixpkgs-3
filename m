From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] boost: limit concurrent jobs to the maximum supported number
Date: Sun, 23 Sep 2018 22:28:06 +0000
Message-ID: <47255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47255
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Versions of b2 before 1.65 have job limits; specifically:
  - Versions before 1.58 support [up to 64 jobs][0]
  - Versions before 1.65 support [up to 256 jobs][1]

You can see from [the build failures](https://hydra.nixos.org/build/81007373/nixlog/1) that we appear to be running into this error

[0]: https://github.com/boostorg/build/commit/0ef40cb86728f1cd804830fef89a6d39153ff632
[1]: https://github.com/boostorg/build/commit/316e26ca718afc65d6170029284521392524e4f8

/cc ZHF #45960

~(sent to staging under the assumption that this will be a huge rebuild...)~

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @peti @wkennington

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47255
base-commit: 36e8d638d48cb60052febe191407e7ba011d4c68
