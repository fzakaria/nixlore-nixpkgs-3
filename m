From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to build master on NixOS
Date: Sun, 14 Dec 2014 21:15:39 +0000
Message-ID: <5335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5335
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to build the latest master on Arch Linux, without much success.  It seems like, during the build, the network becomes inaccessible and the source cannot be downloaded.

To build I am trying to run 

```
nix-shell -p haskellPackages.ghc -I nixpkgs=nixpkgs/upstream --option use-binary-caches false
```

and get this [output](http://pastebin.com/5CWBGKJB).  `nixpkgs/upstream` is a clean clone of NixOS/nixpkgs master.  I'm able to access the network from the shell both before and after, so it's not a network problem.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5335
