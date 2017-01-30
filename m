From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to use breeze-plymouth
Date: Mon, 30 Jan 2017 11:11:07 +0000
Message-ID: <22292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22292
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to use ```breeze-plymouth``` makes ```nixos-rebuild``` fail:

```sh
  output ‘/nix/store/l3xipkcs93ddcd9lsfjrknymn1z538k6-extra-utils’ is not allowed to refer to path ‘/nix/store/7mni656sr2prhx5qj1cwpgk7hkdf68lz-plymouth-0.9.2’
```

Cc: @ttuegel

### Steps to reproduce

```nix 
boot.plymouth.themePackages = with pkgs; [ kde5.breeze-plymouth];
```

Then we get the error above.

## Technical details

* NixOS: 17.03.git.0353b9662aM (Gorilla)
* Nix: nix-env (Nix) 1.11.6
* nixpkgs: 17.03.git.2f06667cdaM

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22292
