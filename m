From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Giant options.xml.drv file in 20.03
Date: Tue, 31 Mar 2020 09:35:05 +0000
Message-ID: <83863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83863
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Instantiation of NixOS 20.03 configurations produces a giant `options.xml.drv` file in the Nix store:
```
-r--r--r-- 2 root root 10881819 Jan  1  1970 /nix/store/lcfyjwbz110wz9ykb6v9wv17mf38aikc-options.xml.drv
 ```
This can cause a stack overflow in Nix (https://github.com/NixOS/nix/issues/3462). Apart from that, writing a 10 MB .drv file on every instantiation is quite wasteful in terms of disk space and evaluation time.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83863
