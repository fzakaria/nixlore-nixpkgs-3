From: "codyleyu" <codyleyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Upgrade Nuget version from 2.8.5 to 3.4.3
Date: Thu, 08 Mar 2018 16:03:32 +0000
Message-ID: <36534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36534
X-GitHub-Login: codyleyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I want to pull in my binary dependencies with NuGet package restore, but NuGet 2.8.5 is too old and not compatible with some of the packages I'm attempting to restore.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [X ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
Seems to work on macOS:
CodyYu:nixpkgs codyyu$ nix-build -A dotnetPackages.Nuget
/nix/store/gh7sjjvjalyh4chva6mszwd1pagl6i2x-Nuget-3.4.3

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36534
base-commit: bad291e9337c9ad441b06aa88106c5fca457eb85
