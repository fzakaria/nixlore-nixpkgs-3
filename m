From: "rydnr" <rydnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Pharo VM 64b upgraded to support Pharo 7 and Pharo 8 images
Date: Fri, 09 Aug 2019 15:09:07 +0000
Message-ID: <66387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66387
X-GitHub-Login: rydnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Current Pharo package (specifically, spur64) contains a Smalltalk VM that doesn't work correctly with Pharo 7 and Pharo 8 images. It shows a blank screen. Also, some recent Pharo distributions (such as GToolkit https://github.com/feenkcom/gtoolkit) require libmoz2d to be installed.

This PR includes the work from @lukego for spur64. For 32b there's still some work to be done, so it's left as is.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66387
base-commit: 7a9ca5ad1ca8e10df02acbcf330a16e054b72cc0
