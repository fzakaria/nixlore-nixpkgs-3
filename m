From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Node 6 is due to go EOL on 2019-04-30
Date: Thu, 04 Apr 2019 04:14:15 +0000
Message-ID: <58953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58953
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Node 6 is due to go End-of-Life on 2019-04-30 https://github.com/nodejs/Release

In d956f2279b8ac02bd9e48cf2a09dcb66383ab6be there are still references to nodejs-6_x
```
$ git grep nodejs-6_x
pkgs/development/node-packages/composition-v6.nix:  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-6_x"}:
pkgs/development/web/remarkjs/nodepkgs.nix:  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-6_x"}:
pkgs/misc/base16-builder/default.nix:  #            --pkg-name nodejs-6_x
pkgs/misc/base16-builder/node-packages.nix:  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-6_x"}:
pkgs/servers/web-apps/codimd/CodeMirror/default.nix:{ stdenv, pkgs, buildEnv, fetchFromGitHub, nodejs-6_x, phantomjs2, which }:
pkgs/servers/web-apps/codimd/CodeMirror/default.nix:  buildInputs = [ nodejs-6_x phantomjs-prebuilt ] ++ (stdenv.lib.attrVals [
pkgs/servers/web-apps/codimd/CodeMirror/node.nix:  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-6_x"}:
pkgs/servers/web-apps/codimd/default.nix:, fetchpatch, nodejs-6_x, phantomjs2, runtimeShell }:
pkgs/servers/web-apps/codimd/default.nix:  buildInputs = [ nodejs-6_x ];
pkgs/servers/web-apps/codimd/default.nix:      ${nodejs-6_x}/bin/node $out/app.js
pkgs/servers/web-apps/codimd/node.nix:  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-6_x"}:
pkgs/tools/networking/airfield/node.nix:  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-6_x"}:
pkgs/tools/package-management/nixui/nixui.nix:  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-6_x"}:
pkgs/tools/security/bitwarden-cli/node-packages.nix:  }, system ? builtins.currentSystem, nodejs ? pkgs."nodejs-6_x"}:
pkgs/top-level/all-packages.nix:  nodejs-6_x = callPackage ../development/web/nodejs/v6.nix {};
pkgs/top-level/all-packages.nix:    nodejs = pkgs.nodejs-6_x;
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58953
