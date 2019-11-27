From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yafaray-core: switch to opencv4
Date: Wed, 27 Nov 2019 21:18:46 +0000
Message-ID: <74370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74370
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
opencv2 is essentially EOL and has security concerns

OpenCV is used for image denoising in `yafaray-core`

Tested this by rendering the extremely convenient, denoising-enabled test scene provided in the yafaray source https://github.com/YafaRay/Core/tree/master/tests/test01 , which incidentally would probably be fairly easy to turn into an `installCheck` in case anyone wanted to have a go - the only tricky thing would be to allow a tolerance of difference against the reference image, due to e.g. image noise.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @Hodapp87

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74370
base-commit: 0ee0489d42e6f0df5991113caee6feae97bca057
