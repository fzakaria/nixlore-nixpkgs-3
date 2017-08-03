From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Nwjs 0.23
Date: Thu, 03 Aug 2017 00:41:26 +0000
Message-ID: <27882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27882
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Remove the unmaintained old versions and update to the newest.

@matejc nixui was the only program depending on it, they seem to have changed their API
```
> result/bin/nixui 
[0803/022746.783454:WARNING:chrome_main_delegate.cc(569)] final extension: 
fs.js:953
  binding.stat(pathModule._makeLong(path));
          ^

Error: ENOENT: no such file or directory, stat '/etc/nixos/hardware-configuration.nix'
    at Object.fs.statSync (fs.js:953:11)
    at /nix/store/f2mc0v8fbrf3b23gq28j40j3d9fb184c-node-nixui-0.2.1/lib/node_modules/nixui/src/data.js:89:16
    at Array.forEach (<anonymous>)
    at HTMLElement.dbs.configurations (/nix/store/f2mc0v8fbrf3b23gq28j40j3d9fb184c-node-nixui-0.2.1/lib/node_modules/nixui/src/data.js:88:20)
```
I wouldn’t want to merge this until nixui is patched to work with `0.23`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27882
base-commit: 0f6286cc4b82ab2568ed53f99977b54c8e67fc56
