From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lmdb: fix build on OSX
Date: Tue, 20 Oct 2015 14:31:28 +0000
Message-ID: <10499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10499
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes:

```
gcc -pthread -O2 -g -W -Wall -Wno-unused-parameter -Wbad-function-cast -Wuninitialized   -c mdb.c
/nix/store/av9ybf7c0dr2mscxs5ccp8506ckvnj3l-bash-4.3-p42/bin/bash: gcc: command not found
```

I'm not too familar with nix on osx but I guess gcc isn't symlinked to clang in builds for some reason? Seems weird that I have to do this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10499
base-commit: 2b71fdbbc36e560b73da5a6a6c10505f82decc80
