From: "castilma" <castilma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can't install skype.
Date: Tue, 31 Oct 2017 17:32:26 +0000
Message-ID: <31047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31047
X-GitHub-Login: castilma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
when trying to install skype 5.4 with `nix-env -iA nixos.skype` the download fails with a 404.
[indeed](https://repo.skype.com/deb/pool/main/s/skypeforlinux/), the requested file is no longer there.
this package needds to be updated.

as a temporary workaround, one could add this to .config/nixpkgs/config.nix:
```
{
...
    myskype = pkgs.skype.overrideAttrs (oldAttrs: rec {
      src = pkgs.fetchurl {
        url = "https://repo.skype.com/deb/pool/main/s/skypeforlinux/skypeforlinux_5.5.0.1_amd64.deb";
        sha256 = "1r65qlsjwp0n0fmlhvbp71h03b3x73r26jk9f4q687sjqnzmkvcr"; };
     });
...
}
```
and install through `nix-env -iA nixos.myskype`


another question would be, why we are using 5.4 if there is already 8.10?

## Technical details

* System: 17.03.1938.630dbfe672 (Gorilla)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "17.09.1905.a0b50eab59"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31047
