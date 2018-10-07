From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocamlPackages.unison: package doesn't build on NixOS 18.09
Date: Sun, 07 Oct 2018 18:48:49 +0000
Message-ID: <48018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48018
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

[Unison 2.48.4](https://github.com/NixOS/nixpkgs/blob/92a047a6c4d46a222e9c323ea85882d0a7a13af8/pkgs/applications/networking/sync/unison/default.nix) doesn't build anymore since the default version of Ocaml has been changed from 4.04 to 4.06 in `release-18.09`.

Upgrading to [Unison v2.48.15v4](https://github.com/bcpierce00/unison/releases/tag/v2.48.15v4) which adds support for OCaml 4.06 is needed.

Switching to the latest version in the 2.51.x branch might break some client-server installations, so another package should perhaps be created to support this release.

CC package maintainer: @viric 

### Steps to reproduce

Install `ocamlPackages.unison` on NixOS 18.09.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

_Not relevant_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48018
