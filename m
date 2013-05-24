From: "zefhemel" <zefhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Upgrade node.js 0.8 -> 0.10, fix Mac build
Date: Fri, 24 May 2013 12:29:14 +0000
Message-ID: <558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558
X-GitHub-Login: zefhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch does three things:
1. Upgrade node.js from 0.8.x to 0.10.x
2. No longer use a shared v8. This is nice in theory, but results in compatibility problems. For instance to upgrade from .8 to .10 I would also have to upgrade the v8 expression, which is not trivial (got gyp errors trying to do that) and may break other packages that rely on the older v8. node.js comes with v8, so let's just use that version.
3. Fix Mac support

---
GitHub: https://github.com/NixOS/nixpkgs/pull/558
base-commit: 482c63e5023167d06f8f342f185ff859fd112d57
