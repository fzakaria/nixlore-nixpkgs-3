From: "ajrouvoet" <ajrouvoet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libspatialite: builds fine on darwin, but platform is disabled
Date: Mon, 12 Sep 2016 13:05:06 +0000
Message-ID: <18537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18537
X-GitHub-Login: ajrouvoet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The package libspatialite has `meta.platforms = linux` but is documented to work fine on darwin.
The current derivation indeed does not build, but only because libiconv is missing from buildInputs.
### Steps to reproduce

Add libiconv as a buildInput to `nixpkgs/pkgs/development/libraries/libspatialite/default.nix` and  add `platforms.darwin` to `meta.platforms` and build on darwin. It succeeds!
## Technical details
- Nixpkgs version: 16.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18537
