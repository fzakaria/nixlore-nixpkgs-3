From: "seanparsons" <seanparsons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pulp node package breaks with error about asyncWrite.
Date: Sat, 12 May 2018 15:26:23 +0000
Message-ID: <40406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40406
X-GitHub-Login: seanparsons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When trying to invoke `pulp init` with the version supplied in nixpkgs it breaks with the following error:

```
/nix/store/qmms9252s15znp1wj7c8n71q3vsysbnh-node-pulp-12.0.1/lib/node_modules/pulp/node_modules/readable-stream/lib/_stream_writable.js:470
      asyncWrite(afterWrite, stream, state, finished, cb);
      ^

TypeError: asyncWrite is not a function
    at onwrite (/nix/store/qmms9252s15znp1wj7c8n71q3vsysbnh-node-pulp-12.0.1/lib/node_modules/pulp/node_modules/readable-stream/lib/_stream_writable.js:470:7)
    at WritableState.onwrite (/nix/store/qmms9252s15znp1wj7c8n71q3vsysbnh-node-pulp-12.0.1/lib/node_modules/pulp/node_modules/readable-stream/lib/_stream_writable.js:180:5)
    at ConcatStream._write (/nix/store/qmms9252s15znp1wj7c8n71q3vsysbnh-node-pulp-12.0.1/lib/node_modules/pulp/node_modules/concat-stream/index.js:46:3)
    at doWrite (/nix/store/qmms9252s15znp1wj7c8n71q3vsysbnh-node-pulp-12.0.1/lib/node_modules/pulp/node_modules/readable-stream/lib/_stream_writable.js:418:64)
    at writeOrBuffer (/nix/store/qmms9252s15znp1wj7c8n71q3vsysbnh-node-pulp-12.0.1/lib/node_modules/pulp/node_modules/readable-stream/lib/_stream_writable.js:407:5)
    at ConcatStream.Writable.write (/nix/store/qmms9252s15znp1wj7c8n71q3vsysbnh-node-pulp-12.0.1/lib/node_modules/pulp/node_modules/readable-stream/lib/_stream_writable.js:334:11)
    at Socket.ondata (_stream_readable.js:555:20)
    at emitOne (events.js:96:13)
    at Socket.emit (events.js:188:7)
    at readableAddChunk (_stream_readable.js:176:18)
```


### Steps to reproduce

Note: If successful this will start creating a project in the current directory.

`nix-shell -p node8Packages.pulp -p haskellPackages.purescript --command "pulp init"`

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.37, NixOS, 18.03.132304.45cd6090d9a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.03.132304.45cd6090d9a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40406
