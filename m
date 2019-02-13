From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: generateing node-packages resulting in strange error
Date: Wed, 13 Feb 2019 12:57:24 +0000
Message-ID: <55702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55702
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In terms of security this error which comes after running `pkgs/development/node-packages/generate.sh` looks spooky. I bumped into this when bumping webpack-cli version for the package lumo. I'm running on latest master.
```
http request GET http://registry.npmjs.org/json-rpc2
http 200 http://registry.npmjs.org/json-rpc2
info attempt registry request try #1 at 1:46:51 PM
http request GET http://registry.npmjs.org/lodash
http 200 http://registry.npmjs.org/lodash
Cloning git repository: https://github.com/okTurtles/node-dns.git
Cloning into 'node-dns'...
remote: Enumerating objects: 1556, done.
remote: Total 1556 (delta 0), reused 0 (delta 0), pack-reused 1556
Receiving objects: 100% (1556/1556), 460.48 KiB | 1.42 MiB/s, done.
Resolving deltas: 100% (913/913), done.
Parsing the revision of commitish: 08433ec98f517eed3c6d5e47bdf62603539cd402
Checking out revision: 08433ec98f517eed3c6d5e47bdf62603539cd402
Note: checking out '08433ec98f517eed3c6d5e47bdf62603539cd402'.

You are in 'detached HEAD' state. You can look around, make experimental
changes and commit them, and you can discard any commits you make in this
state without impacting any branches by performing another checkout.

If you want to create a new branch to retain commits you create, you may
do so (now or later) by using -b with the checkout command again. Example:

  git checkout -b <new-branch-name>

HEAD is now at 08433ec Updated native-dns-packet to fix exceptions on Packet.write.
nix-hash: symbol lookup error: nix-hash: undefined symbol: _ZN3nix21restoreMountNamespaceEv
nix-hash exited with status: 127
```
ADDED:
This is coming from https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/node-packages/node-packages-v10.json#L20

which has a git dep: https://github.com/okTurtles/dnschain/blob/master/package.json#L47

these are all very old commits, maybe nix-hash is just failing here for some reason, or node2nix?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55702
