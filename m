From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] weechatScripts: recurseIntoAttrs
Date: Sat, 16 Nov 2019 12:54:28 +0000
Message-ID: <73495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73495
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In 8f86439f7583 @oxij marked the `weechatScripts` set as `dontRecurseIntoAttrs`.

That didn't really change anything, just made it more explicit that those attributes are not traversed.

This seems to cause @GrahamcOfBorg to not detect and test changes to these outputs, like in #73460.

I don't know the policy on when (not) to use `recurseIntoAttrs`, so this is a question worded as a PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73495
base-commit: 16281a9b5379819d305d60d2ae4edf595f1cfaba
