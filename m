From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build cache is somehow invalidated when using a GitHub channel link
Date: Tue, 13 Dec 2016 14:16:10 +0000
Message-ID: <21124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21124
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm on macOS. If I try to run the following command, most of the packages I need are downloaded from the cache:

```shell
NIX_PATH=nixpkgs=https://d3g5gsiof5omrk.cloudfront.net/nixpkgs/nixpkgs-17.03pre96825.497e6d2/nixexprs.tar.xz nix-shell -p nixops
```

However, if I run *this* command, it tries to build almost everything from source!

```shell
NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs-channels/archive/497e6d2f1d149f5fbe004e15fe8c384eed993943.zip nix-shell -p nixops
```

These are both theoretically pointing to the same hashes. I downloaded both URLs, unpacked them, and did a diff, which can be seen here: http://lpaste.net/3692518688725925888

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21124
