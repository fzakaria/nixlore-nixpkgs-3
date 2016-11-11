From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] top-level: Make cross compiling slightly saner
Date: Fri, 11 Nov 2016 04:23:55 +0000
Message-ID: <20336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20336
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Removes the weird stdenv cycle used to match the old infrastructure.
It turns out that matching it so precisely is not needed.

CC @nbp 

###### Things done

Tested with https://gist.github.com/Ericson2314/fc745290db68b20235bdc457961b3658, try:
```
nix-instantiate --eval -E 'import (builtins.fetchTarball https://gist.github.com/Ericson2314/fc745290db68b20235bdc457961b3658/archive/master.tar.gz) { me = "184adcc98c27bb75ad7f59c09dd93bfd978c24e6"; base = "a24728fe295f28648f1812b3565541f7ef6269f1"; }' -A testsPass
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20336
base-commit: 54199414e38081e016e7a525c90bcdbcd392621a
