From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add libstdc++.dylib to pure-darwin system deps
Date: Thu, 22 Oct 2015 23:05:17 +0000
Message-ID: <10553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10553
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the node modules with npm bindings calls `cc` with `-lstdc++`, and clang can't find the dynamic library without this patch.

But I'm not sure this patch is the way to do it, I'll be glad if someone shows a better way than depending on a system lib.

cc @pikajude

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10553
base-commit: b7844945776ede6dadbdd065b5c49b2f97d2f459
