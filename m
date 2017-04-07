From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing man pages for packages with multiple outputs
Date: Fri, 07 Apr 2017 18:14:08 +0000
Message-ID: <24717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24717
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

For packages with multiple outputs the default meta.outputsToInstall is `[ "out" ]` which won't install any documents/man pages required by this. On NixOS this is resolved using the man module as shown in the link below:

  https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/man.nix#L27

On other platforms such as Linux or Darwin, this NixOS option doesn't trigger and the meta.outputsToInstall defaults to `["out"]` which means missing man pages for any package that uses multiple outputs to separate its man pages.

This can be fixed by modifying the meta.outputsToInstall attribute for the specific package, but I feel like this behavior isn't intended and is more of a bug. Patching each package where including manuals makes sense seems like a pain.

### Steps to reproduce

On Darwin/Linux:

    nix-env -i nix
    nix-env --help || man nix-env || echo "Nobody here but us chickens"

## Technical details

* System: darwin x86_64
* Nix version: 1.11.8
* Nixpkgs version: 17.09pre105100.78adf1832f

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24717
