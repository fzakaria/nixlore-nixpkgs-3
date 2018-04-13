From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [18.03]: haskellPackages: disable some failing hydra builds
Date: Fri, 13 Apr 2018 16:35:05 +0000
Message-ID: <38908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38908
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Disable failing hydra builds of 
`haskellPackages.{fsnotify-conduit,powerqueue-distributed,rocksdb-haskell}`
by setting `hydraPlatforms = stdenv.lib.platforms.none;`.

This was already done on master, but not yet on 18.03.

/cc ZHF #36453 

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38908
base-commit: 9ec5ff26ba63d9d86bf063a69ddc34562f556c8c
