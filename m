From: "greyson" <greyson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Testing package documentation needs elaboration.
Date: Thu, 01 Sep 2016 15:37:46 +0000
Message-ID: <18193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18193
X-GitHub-Login: greyson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While trying to debug a package (based on the un-deprecation-bannered https://nixos.org/wiki/Debugging_a_Nix_Package) using `nix-shell custom-packages.nix -A mypackage` the documentation for walking through the phases indicated to use `buildPhase` and the like -- which did not match up with the custom build phase I had written.

After several hours, and bothering people on #nixos, I was finally pointing in the direction of the _environment variable_ `$buildPhase` rather than the shell function.

http://nixos.org/nixpkgs/manual/#sec-stdenv-phases
### Steps to reproduce

Create a simple derrivation with `buildPhase = "echo 'Sudo, make me a sandwich'"; enter`nix-shell -A simple-derrivation.nix`and note that`type buildPhase` outputs the _default_ buildPhase rather than the whimsical xkcd reference.
### Suggested remedy

Include documentation on the difference between `buildPhase` the shell function (being the default build phase, rather than the one created by the target expression) and the environment variable `$buildPhase` (containing the text of the buildPhase, rather than the name of a function to call)

OR

Rename the `buildPhase` shell function to `defaultBuildPhase` (assumes that `$buildPhase == defaultBuildPhase` unless otherwise specified.
## Technical details
- System: NixOS + Arch/nix 15.09 & 16.03 tried
- Nix version: 1.11.2
- Nixpkgs version: 15.09 first, then upgraded to 16.03.1270.8fe9305 on the implied recommendation of the IRC channel.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18193
