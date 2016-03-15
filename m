From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cassandra: reorganize packages and improvements - call for further help
Date: Tue, 15 Mar 2016 20:12:31 +0000
Message-ID: <13940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13940
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true`
- [x] Built on platform: NixOS
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### Motivation

I wanted to use cassandra from my NixOS pc, unfortunately I found that the current package does not work:

```
$ nix-env -i cassandra
$ cassandra -f
ERROR 19:58:45 Directory /nix/store/zg11dxs5jjzab6wn3f2b8m56xz4ql88j-cassandra-2.1.13/bin/../data/data doesn't exist
ERROR 19:58:45 Has no permission to create /nix/store/zg11dxs5jjzab6wn3f2b8m56xz4ql88j-cassandra-2.1.13/bin/../data/data directory
```
###### Current State
- I found three `*.nix` files for version 1.2, 2.0 and 2.1 which I refactored into a function `common` in `default.nix`.
- removed unsupported cassandra versions 1.2 and 2.0.  Added 2.2 and 3.0 which are the currently maintained ones
###### TODO

I still have some issues I could not yet resolve.  I hope that somebody here can help me with the following:
- [ ] the `cqlsh` (python script `cqlsh.py`) does not find the `readline` library for python and so there is no tab completion :(  Adding `readline` to the `buildInputs` does not work, I guess I have to somehow wrap the `cqlsh` executable such that it can find it, but I do not yet know how.
- [ ] cassandra needs a `data/data` directory to store data.  Currently it points to the install directory in `/nix/store/...` which is read-only and therefore we cannot even start cassandra successfully (see error at the top).  What is the best place to point cassandra to?  Are there any things to consider given that we might want to support use of different cassandra versions from `nix-shell`?
- [ ] cassandra does it's configuration inside the `conf/` folder, which contains files like `cassandra.yaml` and `logback.xml` which users have to be able to adjust to their liking.  Where do we put those? Again under the aspect that we might want to have multiple versions in use with `nix-shell`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13940
base-commit: 0689ff157484409ee11d0b7481b1e14623f4bdda
