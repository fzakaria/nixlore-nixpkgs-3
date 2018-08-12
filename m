From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fetchpatch fails for URLs with colons (invalid character in name)
Date: Sun, 12 Aug 2018 20:44:35 +0000
Message-ID: <44949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44949
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`error: invalid character ':' in name 'master...spheenik:2.12.0-patched.patch'`

### Steps to reproduce

Use the following code in `configuration.nix`:

```
# Patch for better PulseAudio (for QEMU 2.12)
  nixpkgs.config.packageOverrides = pkgs: rec {
    qemu = pkgs.qemu.overrideAttrs (oldAttrs: rec {
      patches = (pkgs.fetchpatch {
        url = "https://github.com/qemu/qemu/compare/master...spheenik:2.12.0-patched.patch";
        sha256 = "09q689p77sw2p8lxdm7w0kl5yx8mmh8d0qfsgzw6hfdsnfhpv77b";
      });
    });
  };
```

(This wouldn't work anyway, as the SHA256 is incorrect, but the point is that Nix fails to even evaluate it here because the name produced by `fetchpatch` of the patch is invalid.)

It appears to be caused by the colon in the URL, which [_is_ allowed in URLs normally](https://www.quora.com/Is-it-safe-to-use-a-colon-in-the-path-of-a-URL).

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.11-ck1, NixOS, 18.09.git.610cd62 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44949
