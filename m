From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] More strict commit policy for stable branch
Date: Thu, 10 Dec 2015 18:32:50 +0000
Message-ID: <11609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11609
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The motivation behind this was a cherry-pick of c204036 to the 15.09 release branch, which broke evaluation. Now I've cherry-picked another commit which was needed by c204036 (58e9440) because otherwise evaluation would fail.

I by myself didn't state a reason at the time where I was cherry-picking the commit but figured that I should have done so after being [noted by @lethalman](https://github.com/NixOS/nixpkgs/commit/fb1377a14aeb06c982098c8b22987708f931743b#commitcomment-14906480) about a related work that removes the changes in the commit I have cherry-picked.

Long story short: If we cherry-pick stuff to any of the release branches, we should explicitly state the reasons _why_ we did so.

Not only because reviewers spend less time wondering about the introduced changes but to give the committer time to rethink about whether it really _is_ necessary to include the change to a supposedly
stable branch.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11609
base-commit: 3f842516a176a8e39cbf3d1f9219a7f9e3c62dd6
