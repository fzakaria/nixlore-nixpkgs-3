From: "sphaugh" <sphaugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: builtins.parseDrvName has trouble with git SHAs in the version component
Date: Sun, 16 Dec 2018 19:28:45 +0000
Message-ID: <52406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52406
X-GitHub-Login: sphaugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```console
nix-repl> builtins.parseDrvName plugins.zsh-autosuggestions.name
{ name = "zsh-autosuggestions-ebaf409"; version = ""; }

nix-repl> builtins.parseDrvName plugins.zsh-completions.name
{ name = "zsh-completions"; version = "09ab969"; }
```

### Steps to reproduce

default.nix:
```nix
{ lib, fetchgit }:

with builtins;

let
  pluginSpecs = map lib.importJSON [
    ./zsh-completions.json
    ./zsh-autosuggestions.json
  ];

  fetchPlugin = plugin: {
    name = baseNameOf plugin.url;
    value = fetchgit {
      inherit (plugin) url rev sha256;
    };
  };

  plugins = map fetchPlugin pluginSpecs;
in
  listToAttrs plugins
```

zsh-completions.json:
```json
{"url":"https://github.com/zsh-users/zsh-completions","rev":"09ab969e206b4c8984cacd588b18676f7f5109aa","date":"2018-09-04T12:26:19+02:00","sha256":"0i0dxwkj8cfcv4wa359l7xmm4x4xdjg4hfi3q8c1yglvzcyhn5gh","fetchSubmodules":false}
```

zsh-autosuggestions.json:
```json
{"url":"https://github.com/zsh-users/zsh-autosuggestions","rev":"ebaf409002be498a681267a75f5efcaf45cd0ccc","date":"2018-07-02T20:59:14-06:00","sha256":"0a9xvabikndac2j29rppwzhsxgzsp40c0wsvh444j71p3xb1qrs6","fetchSubmodules":false}
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.88, NixOS, 18.09.1676.7e88992a8c7 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(sean): `"nixpkgs-19.03pre161900.61c3169a0e1"`
 - channels(root): `"nixos-18.09.1676.7e88992a8c7"`
 - nixpkgs: `/home/sean/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52406
