From: "zhou13" <zhou13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: packageOverrides cannot override findutils.
Date: Thu, 09 Aug 2018 04:23:27 +0000
Message-ID: <44810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44810
X-GitHub-Login: zhou13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`make test` in findutils does not pass on my rootless installation of nix.  So I need to override it to set `doCheck = false`.

### Steps to reproduce

1. Run `nix-env --dry-run -iA nixpkgs.findutils`. I get `/nix/store/bmagxzxiqida1ymfzfcjglipavvy00bx-findutils-4.6.0-info`

2.  Put the following into `.config/nixpkgs/config.nix`:
````
{
  allowUnfree = true;

  packageOverrides = pkgs: {
    findutils = pkgs.findutils.overrideAttrs(oldAttrs: {
      doCheck = false;
    });
  };
}
````

3.  Run `nix-env --dry-run -iA nixpkgs.findutils`.  I still get  `/nix/store/bmagxzxiqida1ymfzfcjglipavvy00bx-findutils-4.6.0-info`.  The hash does not change, which means that `packageOverrides` does not work for findutils.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44810
