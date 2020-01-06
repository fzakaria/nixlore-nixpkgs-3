From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox: Apply a IndexDB Patch (backport)
Date: Mon, 06 Jan 2020 20:24:54 +0000
Message-ID: <77129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77129
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

backport of https://github.com/NixOS/nixpkgs/pull/77126

I tried the fix from https://bugzilla.mozilla.org/show_bug.cgi?id=1601707
but it didn‘t solve my problem https://github.com/vector-im/riot-web/issues/11711

Therefore I instead applied
https://salsa.debian.org/mozilla-team/firefox/commit/e888ce1578d68116949782035f8149cdbc5e832c

which is supposedly a patch for the same problem.

I admit I don‘t know why this helps. I just tried it out because I
heard that the bug does not exist under debian.

cc @andir

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77129
base-commit: d245ff1bb9b582d1dbcdadf74ab1d696fdba5a21
