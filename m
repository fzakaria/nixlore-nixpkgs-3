From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Disable networking.firewall by default
Date: Fri, 12 Feb 2016 17:15:10 +0000
Message-ID: <12957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12957
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This got a bit off-topic in #12927 by [my comment](https://github.com/NixOS/nixpkgs/issues/12927#issuecomment-183372799) against having it enabled by default, so let's continue here instead.

As stated in the comment, we _really_ should focus on not opening ports that are not needed to world instead of putting additional netfilter/conntrack modules in front that will increase the attack vector.

After all, if you _want_ a service to be available to the world, the netfilter can't help you either and if you don't want it to be available, why enable the service (or listening to `::`) in the first place? Everything that we might want to block or disable _can_ be disabled without relying on netfilter, except a few very specific corner cases (like for example port knocking) which where people can still enable it.

The pull request still lacks documentation in the release notes and is primarily there for discussion, in addition to that I'd like to add a few tests (and module fixes) here to ensure that we don't listen to ports that are unnecessary.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12957
base-commit: 1f952e0172818b2185125b7775111040777f69e4
