From: "sleexyz" <sleexyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ranger: fix, added file as a runtime dependency
Date: Mon, 11 Jan 2016 07:29:35 +0000
Message-ID: <12317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12317
X-GitHub-Login: sleexyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `file` to propagatedBuildInputs:

ranger invokes `file` to check MIME types, so if file is not in $PATH, ranger will fail with `[errno 2]: no such file or directory` when a file with no extension was opened.

I tested this fix and now ranger works out of the box.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12317
base-commit: 0d21ba236166fad7815f751101ac0605382732dd
