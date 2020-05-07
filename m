From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [haskell-updates] hackagePackages.neuron: Fix build
Date: Thu, 07 May 2020 17:59:04 +0000
Message-ID: <87206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87206
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**WARNING:** Do not merge, right now this uses a tarball from my personal server, not upstream, as a proof of concept.

###### Motivation for this change

I am trying to get the nice `neuron` app to build.

It is building, but I had to employ weird workarounds.

1. The hackage package is not containing everything needed to actually compile, so pulling the source again from github. This is probably something we should fix on upstream in future releases.
2. The program includes a nix-generate shell script at compiletime. I don‘t know how to do this nicely in nixpkgs without relying on IFD. Would be very open to suggestions.
3. Right now the git version is not set during the build process. That is not a problem, but generated html outputs (UNKNOWN) were normally a git commit id would be.

I will contact upstream regarding all three points.

###### Things to be done

- [x] Add extra-sources on upstream
- [x] Change bash-script to not use IFD on upstream
- [ ] New upstream release

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87206
base-commit: 681b09c047a9a103b077b40b953c0eac4c3dc4e4
