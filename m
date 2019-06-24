From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] journalwatch: fix pytest checks
Date: Mon, 24 Jun 2019 19:52:50 +0000
Message-ID: <63742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63742
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ee20ba83144551497fcecedca277f5de32e81c0c)

Reason: The more strict dependency handling of buildPythonPackage in
19.03 uncovered the error of having pytest as buildInput instead of
checkInput, which leads to a broken package on 19.03.

(Backport of relevant commit from #59424)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63742
base-commit: 01966e8b799e60b58d31b439ec714de47f3a152f
