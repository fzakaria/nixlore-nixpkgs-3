From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wxGTK31 cannot be overriden
Date: Thu, 20 Jun 2019 16:36:10 +0000
Message-ID: <63579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63579
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am trying to package [codelite](https://codelite.org/)-13.0.0, which depends on wxWidgets 3.1 or later. I am putting the following in `/alt/nixpkgs/pkgs/top-level/all-packages.nix`:

``` nix
  codelite = callPackage ../applications/editors/codelite {
    wxGTK = wxGTK31.override { withGtk2 = false; withWebKit = true; };
  };
```

But it does not work:

```
$ nix-build --option sandbox true -K -A codelite
error: anonymous function at /alt/nixpkgs/pkgs/development/libraries/wxwidgets/3.1/default.nix:1:1 called with unexpected argument 'withGtk2', at /alt/nixpkgs/lib/customisation.nix:69:12
(use '--show-trace' to show detailed location information)
```

Currently [`wxGTK31`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/wxwidgets/3.1/default.nix#L7) is defined using `overrideAttribs`

cc @volth 

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.11, NixOS, 19.09pre183392.83ba5afcc96 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre183392.83ba5afcc96"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63579
