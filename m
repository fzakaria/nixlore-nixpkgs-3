From: "ajrouvoet" <ajrouvoet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Postgis doesn't build: attribute version missing
Date: Mon, 19 Sep 2016 15:14:17 +0000
Message-ID: <18762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18762
X-GitHub-Login: ajrouvoet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to include `pkgs.postgis.v_2_2_1` as extraPlugins for `services.postgresql` in a configuration for nixops, deploying from darwin to a virtualbox results in:

```
error: attribute ‘version’ missing, at /nix/store/3gwj4sm07yfzjyn7qj99f5n9xcqb2qmm-nixpkgs-16.09beta264.aadcffc/nixpkgs/pkgs/development/libraries/postgis/default.nix:36:17
```

Building the same configuration, against the same version of nixpkgs _on linux_ builds fine, strangely enough.
### Steps to reproduce

Deploy a nixos configuration that includes 

```
      services.postgresql = {
        enable = true;
    extraPlugins = [ pkgs.postgis.v_2_2_1 ];
        package = pkgs.postgresql;
     }
```

from darwin to a vbox target.
## Technical details
- System: OSX
- Nixpkgs version: 16.09beta264.aadcffc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18762
