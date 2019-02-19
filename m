From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "src" does not accept option path variables as a parameter
Date: Tue, 19 Feb 2019 00:39:47 +0000
Message-ID: <56023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56023
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When attempting to set the src of a package to a non-literal path (say, a types.path option in a module config), Nix won't attempt to import the path the variable in src is pointing to into the Nix store. Mock example:
```
let cfg = config.programs.my-module;
in {
    pkgs.stdenv.mkDerivation rec {
        name = "my-package";
        src = cfg.customProfiles;
        buildCommand = ''cp -r $src/* $out/'';
    }

    options.programs.my-module = {
        my-option = mkOption {
            type = types.path;
            default = /etc/nixos/my-path; # Default or set, it is enough to fail 
        }
    }
}
```
The `cp -r` command will fail due to not being able to find /etc/nixos/my-path, because it has not been able to import it into the Nix store, and thus, it is not one of the inputs.

I guess this may be somewhat intended behaviour, but having an alternative for this would be very nice for some custom configs for certain programs (like firejail wrappers, which are useless for some programs since the last update, due to some default profiles being unsuitable). Maybe a builtin like fetchurl, but for paths (fetchpath?)?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56023
