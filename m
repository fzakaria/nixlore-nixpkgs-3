From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nsswitch: use [NOTFOUND=return] for mdns
Date: Mon, 16 Oct 2017 13:14:32 +0000
Message-ID: <30472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30472
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 987aac7 and issue #18183 were intended to fix support for other
things, but in the process, changed mdns_minimal to use the wrong return
setting, resulting in permanent failures in early boot, affecting things
like issue #30459.

Untested whether this actually solves the problem in #30459, but seems like it's likely more correct anyway, matching the documentation of the whole Internet for the mdns module.

@Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30472
base-commit: 60b0db0e08197b9fd773a417ed96000841a905a5
