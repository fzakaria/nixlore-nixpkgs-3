From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell.lib.justStaticExecutables broken on Darwin
Date: Sun, 25 Mar 2018 02:50:24 +0000
Message-ID: <37750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37750
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the log file: https://hydra.nixos.org/build/71621798/nixlog/2

The key line is:

```
ld: -r and -dead_strip cannot be used together
```

It might be caused by #37509. Once fixed, we should revert e746cbd904c255f81a73a4c1dcff2560fee137fd.

/cc @lnl7 @pikajude @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37750
