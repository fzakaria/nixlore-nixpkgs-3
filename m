From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apacheHttpd package options cannot be properly overridden
Date: Mon, 23 Nov 2015 14:31:13 +0000
Message-ID: <11226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11226
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Problem:** apacheHttpd is called with standard arguments like `sslSupport = true` and should be overridable via config.packageOverrides infrastructure.

```
{ config, pkgs, lib, ... }:
{
  nixpkgs.config.packageOverrides = pkgs:
  rec {
    apacheHttpd_2_2 = pkgs.apacheHttpd_2_2.override { ldapSupport = false; sslSupport = false; };
    apacheHttpd_2_4 = pkgs.apacheHttpd_2_4.override { ldapSupport = false; sslSupport = false; };
    aprutil = pkgs.aprutil.override { ldapSupport = false; sslSupport = false; };
  };
}
```

**Result:**

```
# nixos-rebuild --show-trace build
building the system configuration...
error: while evaluating the attribute ‘buildCommand’ of the derivation ‘nixos-system-*-16.03.git.6d31e9bM’ at /.../nixpkgs/nixos/modules/system/activation/top-level.nix:102:7:
...
assertion failed at /.../nixpkgs/pkgs/servers/http/apache-httpd/2.4.nix:13:1
```

Where 2.4.nix line 13 is the assertion:

```
assert sslSupport -> aprutil.sslSupport && openssl != null;
```

**Expected result:** It should work and build apacheHttpd and aprutil without `sslSupport`.

**Reproducible:** Always.

**Further remarks:**
- apacheHttpd reacts on changing overrides and produces different derivations
- The problem can be mitigated by setting the default values for `sslSupport ? false` and `ldapSupport ? false` in the function argument list of apacheHttpd in 2.4.nix. Then, the overrides get correctly detected and the assertions evaluate properly (including asserting `aprutil.sslSupport`).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11226
