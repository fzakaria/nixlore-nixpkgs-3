From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/22] Ignore error of symlink
Date: Sat, 28 Mar 2020 16:03:20 +0000
Message-ID: <83605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83605
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
When setupCompilerEnvironmentPhase, symlink fails for existing link.
I want to ignore the error.
This pr changes `ln -s` to `ln -sf`.

OS : macos
```
{
  "url": "https://github.com/nixos/nixpkgs-channels.git",
  "rev": "3320a06049fc259e87a2bd98f4cd42f15f746b96",
  "date": "2020-03-26T20:57:21-04:00",
  "sha256": "1g5l186d5xh187vdcpfsz1ff8s749949c1pclvzfkylpar09ldkl",
  "fetchSubmodules": false
}
```
![image](https://user-images.githubusercontent.com/2469618/77827345-6a239900-7158-11ea-8f1b-1075bee4e4bc.png)
https://github.com/hasktorch/hasktorch/runs/541719980

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83605
base-commit: 0af01aa8d1f5be260c125d2568768ff86c088995
