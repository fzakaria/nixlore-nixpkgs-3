From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libstdcxx5 vs stdenv.cc.cc linking issues
Date: Sat, 08 Apr 2017 16:42:22 +0000
Message-ID: <24746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24746
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just leaving this here for people who have the same problem.

```
undefined symbol '_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm'
undefined symbol '_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base'
undefined symbol '_ZSt18_Rb_tree_incrementPKSt18_Rb_tree_node_base'
undefined symbol '_ZSt18_Rb_tree_incrementPSt18_Rb_tree_node_base'
undefined symbol '_ZSt28_Rb_tree_rebalance_for_erasePSt18_Rb_tree_node_baseRS_'
undefined symbol '_ZSt29_Rb_tree_insert_and_rebalancebPSt18_Rb_tree_node_baseS0_RS_'
```

When you you see these linker errors, you most likely depended on `libstdcxx5` (older version of `libstdc++.so`) when you should have depended on `stdenv.cc.cc`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24746
