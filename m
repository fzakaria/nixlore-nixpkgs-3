From: "rydnr" <rydnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/83] Pharo 7 with Firefox's moz2d
Date: Wed, 06 Mar 2019 07:42:14 +0000
Message-ID: <56935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56935
X-GitHub-Login: rydnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Current Pharo package does not work with Pharo 7+ images.
It needs a more recent VM, and many Pharo packages need moz2d to be available for them to work on Pharo 7 or later. For example, GToolkit.

With this PR Pharo 7 or 8
Unfortunately, I've been unable to make Pharo 7 or 8 work on i686. The VM segfaults when performing calls to freetype library. However, that doesn't work with the current Pharo package either. I'll create a new PR once I solve it.

###### Things done

I added "pharo-cog", "pharo-spur32" and "pharo-spur64" to my NixOS environment.systemPackages.
Once the system is rebuilt, I tested both 32b and 64b images:
```
for arch in 64 32; do
  mkdir ${arch};
  pushd ${arch};
  if [ "${arch}" == "32" ]; then path=""; else path="64/"; fi
  for version in 6 7 8; do
    curl get.pharo.org/${path}/${version}0 | bash && mv Pharo.image ${arch}-${version}.image && mv Pharo.changes ${arch}-${version}.changes
  done
  popd;
done
```
I then tried to open each 32b Pharo images with pharo-spur32, and the 64b images with pharo-spur64.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56935
base-commit: 68be6bbc31351a4cf5b6431d746dc390ed29c16c
