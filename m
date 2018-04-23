From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] cc-wrapper use xargs
Date: Mon, 23 Apr 2018 02:36:22 +0000
Message-ID: <39353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39353
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #39175 (hopefully)

This moves the cc-wrapper call to xargs which hopefully can manage the arguments correctly. This is untested but I'm hoping it will work.

Relevant build log:

```
/nix/store/8b0gj3bmcy5bh1zcnhn0146199b3m5kb-clang-wrapper-5.0.1/bin/clang++: line 183: /nix/store/p85m242dg1zd85ln3cg0agx0q1n0n6h0-clang-5.0.1/bin/clang++: Argument list too long
```

 https://hydra.nixos.org/build/73059537/nixlog/1
https://hydra.nixos.org/build/73059537

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39353
base-commit: 70de58343f302d0589826cd1e7aa1873e1a6a9bd
