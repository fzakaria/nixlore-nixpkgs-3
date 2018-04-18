From: "lightdiscord" <lightdiscord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-utils from marketplace crash with space
Date: Wed, 18 Apr 2018 15:13:20 +0000
Message-ID: <39112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39112
X-GitHub-Login: lightdiscord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When a file in the extension contains a space (ex: "./Color Semantics.md") it fails

### Steps to reproduce

```nix
environment.systemPackages = [
    (pkgs.vscode-with-extensions.override {
        vscodeExtensions = pkgs.vscode-utils.extensionsFromVscodeMarketplace [
            {
                name = "theme-panda";
                publisher = "tinkertrain";
                version = "1.2.0";
                sha256 = "0nv71rv7rksqf4hdh7j9iaj4l0xipm67pg8wc5dbipv13liigxdq";
            }
        ];
    })
];
```

## Technical details

```bash
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.15, NixOS, 18.03.131802.4b4bbce199d (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(arnaud): `"nixpkgs-18.09pre135191.1034aa8e9cb"`
 - channels(root): `"nixos-18.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39112
