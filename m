From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Telegraf extraConfig is not recursively merged
Date: Fri, 01 Dec 2017 00:58:05 +0000
Message-ID: <32217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32217
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Telegraf's `extraConfig` option has type `attrs` rather than being a submodule. This attrset is simply converted to TOML to generate the configuration file. Since the configuration consists of a number of nested sets, unexpected behavior occurs when options are set in multiple modules. The set is only merged one level deep, whereas options that use submodules are recursively merged. This makes it impossible to override a single plugin option.

I am currently working around this problem by using `recursiveUpdate` to merge the options, but I think this solution has problems with option priorities and orders.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.16, NixOS, 18.03pre121706.b9347167822 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre121706.b9347167822"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32217
