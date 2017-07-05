From: "phile314-fh" <phile314-fh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PostGIS/GDAL contain unfree dependencies
Date: Wed, 05 Jul 2017 13:38:34 +0000
Message-ID: <27146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27146
X-GitHub-Login: phile314-fh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Postgis in the default configuration cannot be installed anymore without enabling unfree software.

### Steps to reproduce

```
$ nix-shell -p pkgs.postgis.v_2_3_1
error: Package ‘szip-2.1’ in ‘/nix/store/hxks8dzzv92j5h0177p7r2kv6x9vr90n-nixos-unstable.tar.gz/pkgs/development/libraries/szip/default.nix:11’ has an unfree license (‘unfree’), refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.

(use ‘--show-trace’ to show detailed location information)
```

```
$ nix-shell -p pkgs.gdal
error: Package ‘szip-2.1’ in ‘/nix/store/hxks8dzzv92j5h0177p7r2kv6x9vr90n-nixos-unstable.tar.gz/pkgs/development/libraries/szip/default.nix:11’ has an unfree license (‘unfree’), refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.

(use ‘--show-trace’ to show detailed location information)
```


## Technical details

* System: NixOS 17.09 unstable
* Nix version: nix-env (Nix) 1.11.11
* Nixpkgs version: 01c3847b9c656d3829dd947395aacd0f84178eb2
* Sandboxing enabled: no

Dependency Path: Postgis -> GDAL -> hdf4 -> szip

PR introducing this issue: https://github.com/NixOS/nixpkgs/pull/26039

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27146
