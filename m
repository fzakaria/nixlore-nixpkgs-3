From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Debug symbols not available despite following manual
Date: Tue, 11 Dec 2018 14:46:13 +0000
Message-ID: <51872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51872
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'd like to debug an application on NixOS. The application crashes in `libQt5Script.so.5` from the package `qtscript`.  I've looked at [the manual](https://nixos.org/nixos/manual/options.html#opt-environment.enableDebugInfo) for adding debug symbols.

Simply adding `environment.enableDebugInfo = true` does not give me the debug symbols.

A second attempt is to use `packageOverrides`. I've explicitly put `separateDebugInfo = true;` in the `qtscript` package. But it still does not let `nixos-rebuild` install any debug info.

This is the relevant fragment from `/etc/nixos/configuration.nix`:

```
  environment.enableDebugInfo = true;
  nixpkgs.config.packageOverrides = pkgs: {
    qt5 = pkgs.qt5 // {
      qtscript = pkgs.qt5.qtscript.overrideAttrs (attrs: {
        separateDebugInfo = true;
      });
    };
    qt511 = pkgs.qt511 // {
      qtscript = pkgs.qt511.qtscript.overrideAttrs (attrs: {
        separateDebugInfo = true;
      });
    };
  };
```

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.20, NixOS, 18.09.1636.b144dfa3b27 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1636.b144dfa3b27"`
 - channels(oever): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51872
