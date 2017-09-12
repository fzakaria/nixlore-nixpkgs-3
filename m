From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] paths-from-graph.pl: generate the hash of the store path
Date: Tue, 12 Sep 2017 13:43:40 +0000
Message-ID: <29274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29274
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try to fix #29264 

Since I don't perl, I have written this poc to see if it solves my issue. And it does.
With the PR #28561 : 
```
 nix-build ./ -A dockerTools.examples.nix && docker load -i result && docker run --rm nix nix-store --verify-path $(nix-build ./ -A glibc)

```

Note this also increase the compute time of the graph since we have to hash the whole content.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29274
base-commit: 7786aab1736a7feb5c206a2c259efe83893b8ccd
