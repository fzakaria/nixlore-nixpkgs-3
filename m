From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Mitigate Stack Clash
Date: Wed, 21 Jun 2017 17:26:03 +0000
Message-ID: <26750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26750
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the Stack Clash issue rediscovered by Qualys. See https://www.qualys.com/2017/06/19/stack-clash/stack-clash.txt for more information on the topic, specifically section III.

We don't have the proposed kernel mitigation available because it is a Grsecurity feature which we don't support anymore. Other distributions like Gentoo Hardened and Arch already have `-fstack-check` enabled by default.

See the Gentoo page on Stack Clash for more information on this solution: https://wiki.gentoo.org/wiki/Hardened/Gentoo_Hardened_and_Stack_Clash

This unfortunately doesn't apply to clang because `-fstack-check` is a noop there. Note that the GCC implementation also has problems that could be exploited to circumvent these checks but it is still better than keeping it disabled.

This PR also includes fixes for stack clash related problems in the Linux kernel, glibc and exim which were identified by Qualys.

###### Status of this PR

~I'm in the process of recompiling and testing a few packages.~ As this is a security-sensitive issue and a mass rebuild, I opened the PR as soon as possible to let others provide feedback on this change.

This will be merged to `staging`. Everything except the `cc-wrapper` changes will be cherry-picked to `release-17.03`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26750
base-commit: 6338c50a84a4ac64262c3a39d9464df35e9bce87
