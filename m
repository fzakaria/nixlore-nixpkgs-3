From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] dockerTools: fix export
Date: Thu, 13 Feb 2020 22:41:30 +0000
Message-ID: <80068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80068
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

exportImage is currently broken due to a change in runWithOverlay. This fixes exportImage by modifying runWithOverlay slightly. An alternative would be to patch only exportImage, but this would require an extra copy and increase garbage which is undesirable with large docker images.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Test expression used:
```
{ pkgs ? import <nixpkgs> { } }:

with pkgs.dockerTools;

let
  img = pullImage {
    imageName = "alpine";
    imageDigest =
      "sha256:ab00606a42621fb68f2ed6ad3c88be54397f981a7b70a79db3d1172b11c4367d";
    sha256 = "sha256-x8gTbpAxU0wQXxwDUed1Z+fqN/ETZL8dwpQSehf6UU0=";
    finalImageName = "alpine";
    finalImageTag = "latest";
  };

in exportImage { fromImage = img; }
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80068
base-commit: 895f3956d266e2e90b66d03ea97ebc082bffd12c
