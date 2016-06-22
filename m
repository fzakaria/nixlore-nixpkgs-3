From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libav-11.7 fails to build on nixos-unstable
Date: Wed, 22 Jun 2016 00:14:31 +0000
Message-ID: <16411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16411
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nixos-rebuild switch` fails for me because libav 11.7, which I have in `environment.systemPackages`, fails to build.

If I remove libav from `environment.systemPackages`, `nixos-rebuild switch` completes without error.
### Steps to reproduce

To reproduce libav's build failure:
```
$ nix-build '<nixpkgs>' -A libav
```
## Technical details
- System: NixOS `16.09pre85639.453086a (Flounder)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `"16.09pre85639.453086a"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16411
