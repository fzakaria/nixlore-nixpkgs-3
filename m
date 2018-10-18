From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to override "disabled" attribute with overridePythonAttrs
Date: Thu, 18 Oct 2018 13:43:39 +0000
Message-ID: <48663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48663
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```nix
let
  py = python3.override {
    packageOverrides = self: super: {
      affinity = super.affinity.overridePythonAttrs (oldAttrs: rec {
        disabled = false;
        doCheck = false;
      });
```

This fails to evaluate as ```disabled = isPy3k;``` is set in the definition for affinity.

Cc @FRidh  - any thoughts?

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.12, NixOS, 19.03.git.3a22e3007f6M (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48663
