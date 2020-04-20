From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodePackages: regeneration error
Date: Mon, 20 Apr 2020 14:56:57 +0000
Message-ID: <85618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85618
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`pkgs/development/node-packages/generate.sh` on current master fails:
```
< ... omitted ... >
http 200 https://registry.npmjs.org/nodemon
info attempt registry request try #1 at 10:55:29 PM
http request GET https://registry.npmjs.org/ts-node
http 200 https://registry.npmjs.org/ts-node
info attempt registry request try #1 at 10:55:32 PM
http request GET https://registry.npmjs.org/@apollographql%2Fapollo-tools
http 200 https://registry.npmjs.org/@apollographql%2Fapollo-tools
Cannot resolve version: @apollographql/apollo-tools@>=0.4.6 <0.5.0
```
It's hard to discover which package causes the error.
Note that the latest version of package `@apollographql/apollo-tools` on [npm](https://www.npmjs.com/package/@apollographql/apollo-tools) is 0.4.5 now.

**To Reproduce**
Steps to reproduce the behavior:
1. `cd pkgs/development/node-packages && ./generate.sh`

**Expected behavior**
Successfully update `node-packages-v*.nix`.

**Notify maintainers**

@Mic92

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.32, NixOS, 20.09pre221706.b61999e4ad6 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.09pre221706.b61999e4ad6"`
 - channels(oxa): `"home-manager, mozilla"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: nodeModules
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85618
