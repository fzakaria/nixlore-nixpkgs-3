From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix for pytorch-0.4.1 cuda-enabled build.
Date: Wed, 12 Sep 2018 07:38:28 +0000
Message-ID: <46562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46562
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As reported at #46032 pytorch build currently fails. The reason, I believe, is ongoing pytorch and libcaffe merge and related dependencies problems. Basically this patch fixes hard-coded dependency inside build directory.

Also openblas was updated because autograd tests failed with older version, see https://github.com/pytorch/pytorch/issues/11133. Patches were merged into upstream and no longer necessary.

- Built on platform(s)
   - [ X] NixOS

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46562
base-commit: 3a13d6b027e153c1bee23bde16df6b6f1fa2f47f
