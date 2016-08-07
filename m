From: "joehenry087" <joehenry087@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: defining a path for a systemd service breaks the build
Date: Sun, 07 Aug 2016 04:34:41 +0000
Message-ID: <17572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17572
X-GitHub-Login: joehenry087
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If you specify a path attribute for a systemd service it fails because nix can't properly merge the path attribute in.

clever from IRC suggested that this is a nix bug here:
https://github.com/NixOS/nixpkgs/blob/release-16.03/nixos/modules/system/boot/systemd.nix#L224
### Steps to reproduce

put something like this in your config
`systemd.services.myservice = {
        description = "demo app";
        path = "${myenv}/bin"
    };
`
then try to build.
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
- Nix version: (run `nix-env --version`)
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17572
