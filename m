From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: networking cleanup
Date: Mon, 07 Dec 2015 16:08:05 +0000
Message-ID: <11529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11529
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS networking module is a mess. I've been trying to do something about it for a while, and I think I did simplify it somewhat with this patch set, but it has one problem: deprecating/renaming options in submodules doesn't work.

`mkRemovedOptionModule` and `mkRenamedOptionModule` generate a warning inside a submodule, but this warning never get's out to the top-level warnings.

I tried to implement something that could possibly work, but historically all my attempts had failed. NixOS recently introduced `mkRemovedOptionModule` and friends, and I tried to use it, but it did not suffice too.

I want users that define `subnetMask` to get errors, and to implement that behavior without top-level asserts, but all my attempts are either completely ignored in the process of evaluation because these errors don't get computed/propagated to top-level or `subnetMask` asserts produce errors even when it's not defined.

Same problem with `*address` and `*prefixLength` options.

I actually have a continuation of this patch set that then breaks networking into a series of independent modules and adds new useful assertions, but I didn't merge it with the current master yet, and don't want to do it until this gets to work properly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11529
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
