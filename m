From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] travis-nox-review-pr: Try to detect if the build ran out of memory
Date: Sat, 20 Jun 2015 18:18:49 +0000
Message-ID: <8436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8436
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis builds sometimes fail because Travis doesn't have much memory.
When it happens, the failure reason is often hard to see in the logs and
is confusing (especially for new contributors).

Try to detect OOM errors in dmesg and give a warning when it happens.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8436
base-commit: 8e7b1f2ac2e261d5a644fef860a0d050ea227c06
