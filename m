From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-option` should show the type of an option
Date: Thu, 03 Aug 2017 22:33:14 +0000
Message-ID: <27920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27920
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We can currently display a NixOS module option type using, for example:
`(types.enum ["foo" "bar"]).description`.

It seems to me that, to maximize usability, `nixos-option` should display this string.

Also, the [NixOS options browser](https://nixos.org/nixos/options.html) should display this information.
Perhaps it should be toggleable, though, since options involving submodule types could be quite large.

EDIT: Apparently the `description` field is currently `"submodule"` for any submodule type. It would be nice to either pretty-print the whole type or output some kind of structured data there.

### Steps to reproduce

Run `nixos-option services.postgresql.enable`. There is no indication of the type of this option other than the default/example values.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27920
